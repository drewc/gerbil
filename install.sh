#!/bin/sh
set -e
cd $(dirname "$0")

die() {
  echo "install failed"
  exit 1
}

install() {
    local prefix="${1}"
    mkdir -p "${prefix}" || die
    cp -av build/* "${prefix}" || die
    if [ -f build/.alpine-image/gerbil.id ]; then
        local image_dir="${prefix}/share/images/alpine"
        mkdir -p "$image_dir" || die
        command install -m 644 build/.alpine-image/gerbil.tar build/.alpine-image/gerbil.id "$image_dir/" || die
    fi
    install_src "${prefix}" || die
    mkdir -p "${prefix}/share/ensemble/systemd" || die
    command install -m 644 etc/systemd/gerbil-ensemble@.service etc/systemd/gerbil-ensemble-native@.service \
        "${prefix}/share/ensemble/systemd/" || die
    mkdir -p "${prefix}/share/emacs/site-lisp" || die
    cp -v etc/gerbil-mode.el "${prefix}/share/emacs/site-lisp" || die
    cp -v src/gambit/misc/gambit.el "${prefix}/share/emacs/site-lisp" || die
}

install_src() {
    local prefix="${1}"
    mkdir -p "${prefix}/src" || die
    touch "${prefix}/src/gerbil.pkg" || die
    install_src_files src/gerbil/core "${prefix}" || die
    install_src_files src/gerbil/runtime "${prefix}" || die
    install_src_files src/gerbil/expander "${prefix}" || die
    install_src_files src/gerbil/compiler "${prefix}" || die
    cp -v src/gerbil/*.ss "${prefix}/src/gerbil" || die
    install_src_files src/std "${prefix}" || die
    install_src_files src/tools "${prefix}" || die
    install_src_files src/lang/gerbil "${prefix}" || die
    install_src_files src/tutorial "${prefix}" || die
}

install_src_files() {
    local src="${1}"
    local dest="${2}"
    for f in $(find "${src}" -name \*.ss -o -name \*.ssi -o -name \*.scm -o -name \*.c -o -name \*.h | grep -v "/[.]gerbil" | grep -v build.ss); do
        mkdir -p $(dirname "${dest}/${f}") || die
        cp -v "${f}" "${dest}/${f}" || die
    done
}

# Point base/name at target, replacing only a symbolic link: with a prefix that
# other software shares, such as /usr/local, base/bin is a directory of its own.
link_entry() {
    local base="${1}"
    local name="${2}"
    local target="${3}"
    if [ -L "${base}/${name}" ] || [ ! -e "${base}/${name}" ]; then
        (cd "${base}" && rm -f "${name}" && ln -s "${target}" "${name}") || die
    else
        echo "not replacing ${base}/${name}, which is not a symbolic link"
        link_skipped=yes
    fi
}

link_version() {
    local base="${1}"
    local version="${2}"
    local link_skipped=
    local name
    link_entry "${base}" current "${version}"
    # All the other links would point into an unrelated directory.
    if [ -z "${link_skipped}" ]; then
        for name in bin lib include src share; do
            link_entry "${base}" "${name}" "current/${name}"
        done
    fi
    if [ -n "${link_skipped}" ]; then
        echo "Gerbil is installed in ${GERBIL_PREFIX}; add ${GERBIL_PREFIX}/bin to your PATH"
    fi
}

if [ -e build-env.sh ]; then
    . ./build-env.sh
else
    echo "build-env.sh does not exist; did you run configure?"
    die
fi

install "${DESTDIR}${GERBIL_PREFIX}"

GERBIL_BASE=$(dirname "${GERBIL_PREFIX}")
if [ "${GERBIL_BASE}/${GERBIL_VERSION}" = "${GERBIL_PREFIX}" ]; then
    link_version "${DESTDIR}${GERBIL_BASE}" "${GERBIL_VERSION}"
fi
