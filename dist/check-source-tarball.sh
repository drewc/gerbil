#!/bin/sh
# Build, install and use a tarball of dist/source-tarball.sh in a container that
# has no git and no network, as packagers do.
#
# usage: dist/check-source-tarball.sh TARBALL [JOBS]
#
# It runs podman, or the program that $docker names.
set -eu
[ $# -ge 1 ] && [ $# -le 2 ] || { echo "usage: $0 TARBALL [JOBS]" >&2; exit 2; }

docker=${docker:-podman}
tarball=$(cd "$(dirname "$1")" && pwd)/$(basename "$1")
name=$(basename "$tarball" .tar.gz)
image=localhost/gerbil/check-source-tarball

"$docker" build -t "$image" - <<'END'
FROM docker.io/library/debian:13-slim
RUN apt-get update && apt-get install -y --no-install-recommends \
    gcc g++ libc6-dev make pkg-config libssl-dev zlib1g-dev libsqlite3-dev
END

"$docker" run --rm -i --network none -e NAME="$name" -e GERBIL_BUILD_CORES="${2:-1}" \
    -v "$tarball:/$name.tar.gz:ro" "$image" sh -eu <<'END'
check() {
if command -v git; then echo "the image has git" >&2; exit 1; fi
mkdir /work && cd /work
tar -xzf "/$NAME.tar.gz" && cd "$NAME"
./configure --prefix=/opt/gerbil --enable-march=
make
make install > /tmp/install.log
. ./MANIFEST

cd /tmp
export PATH="/opt/gerbil/bin:$PATH"
gerbil version
gerbil version | grep -F "$gerbil_stamp_version"
gerbil version | grep -F "$gambit_stamp_version"
cat > hello.ss <<'SCHEME'
(import :std/crypto/digest)
(export main)
(def (main . args)
  (displayln "hello " (u8vector-length (sha256 (string->utf8 "gerbil")))))
SCHEME
gxc -exe -o hello hello.ss
test "$(./hello)" = "hello 32"
echo "OK $NAME"
}
# the whole script is read before the build can read from its input
check < /dev/null
END
