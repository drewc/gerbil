#!/bin/sh
# Package the Gerbil in /opt/gerbil with nfpm (https://nfpm.goreleaser.com).
# Runs in the container that built it.
#
# usage: package.sh FORMAT TAG REVISION OUTPUT DEPENDENCY...
#
# TAG is that of Git, such as v0.19, or v0.19-dev-12-gabcdef0 between releases.
# REVISION counts the packages of one TAG.
set -eu

format=$1 tag=$2 revision=$3 output=$4
shift 4

# Split TAG into the version, what precedes its release (dev, rc1) and the
# commits since then, to write them so that the package manager sorts them
# right: 0.19-dev < 0.19-dev-12 < 0.19-rc1 < 0.19 < 0.19-3.
rest=${tag#v}
commits=
case $rest in
    *-[0-9]*-g[0-9a-f]*)
        commit=${rest##*-}
        rest=${rest%-*}
        commits=${rest##*-}
        rest=${rest%-*}
        ;;
esac
version=${rest%%-*}
pre=${rest#"$version"}
pre=${pre#-}
case $version in
    [0-9]*) ;;
    *) echo "$0: $tag is not a version" >&2; exit 2 ;;
esac

. /etc/os-release
case $format in
    apk)
        # only known suffixes, with a number: _alpha < _rc < none < _p
        case $pre in
            '') version=$version${commits:+_p$commits} ;;
            rc*) version=${version}_$pre${commits:+_p$commits} ;;
            *) version=${version}_alpha${commits:-0} ;;
        esac
        ;;
    archlinux)
        # letters right after the number sort before it
        version=$version$pre${commits:+.r$commits.$commit}
        ;;
    deb | rpm)
        version=$version${pre:+~$pre}${commits:+^$commits.$commit}
        if [ "$format" = deb ]; then
            version=$(echo "$version" | tr ^ +)
            revision=$revision~$ID$VERSION_ID
        else
            revision=$revision$(rpm -E '%{?dist}')
        fi
        ;;
    *)
        echo "$0: unknown package format $format" >&2
        exit 2
        ;;
esac

case $(uname -m) in
    x86_64) arch=amd64 ;;
    aarch64) arch=arm64 ;;
    *) arch=$(uname -m) ;;
esac

config=$(mktemp)
{
    cat <<END
name: gerbil-scheme
arch: $arch
version: "$version"
version_schema: none
release: "$revision"
section: lisp
priority: optional
maintainer: The Gerbil contributors <https://git.cons.io/mighty-gerbils/gerbil>
homepage: https://cons.io
license: Apache-2.0 OR LGPL-2.1-or-later
description: |-
  Gerbil Scheme, a Lisp for systems programming
  A dialect of Scheme with a state of the art macro and module system on top
  of the Gambit compiler, and a large standard library.
deb:
  compression: zstd
rpm:
  compression: zstd
depends:
END
    printf '  - %s\n' "$@"
    cat <<END
contents:
  - src: /opt/gerbil
    dst: /opt/gerbil
    type: tree
END
    # not gsc: that is Ghostscript on some systems
    for path in /opt/gerbil/bin/gerbil /opt/gerbil/bin/gx*; do
        cat <<END
  - src: $path
    dst: /usr/bin/${path##*/}
    type: symlink
END
    done
} > "$config"

mkdir -p "$output"
nfpm package --config "$config" --packager "$format" --target "$output"
