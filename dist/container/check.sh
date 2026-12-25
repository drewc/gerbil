#!/bin/sh
# Check the Gerbil that is installed in a container: the version, and that
# programs which use the C libraries of std run, compiled and not.
#
# usage: check.sh TAG
set -eu

tag=$1
gerbil version
gerbil version | grep -qF "$tag"

# The options that link programs mustn't name directories of the build.
if find /opt/gerbil/lib/static/ -name '*.ldd' -exec grep /usr/src {} + | grep .; then
    echo "$0: the link options have paths of the build" >&2
    exit 1
fi

dir=$(mktemp -d)
cd "$dir"
export GERBIL_PATH="$dir/.gerbil"
cat > hello.ss <<'END'
(import :std/crypto/digest :std/db/db :std/db/interface :std/db/sqlite
        :std/encoding/zlib :std/net/ssl)
(export main)
(def (main . args)
  (let (db (new-db (sqlite-open ":memory:")))
    (let ((text (string->utf8 "gerbil"))
          (rows (DB-query db "SELECT 6 * 7" [])))
      (DB-close db)
      (displayln "hello " (u8vector-length (sha256 text))
                 " " (utf8->string (uncompress (compress text)))
                 " " (car rows)))))
END
expect() {
    status=0
    got=$("$@" 2>&1) || status=$?
    if [ "$status" -ne 0 ] || [ "$got" != "hello 32 gerbil 42" ]; then
        printf '%s: %s exited with status %s and gave:\n%s\n' check.sh "$*" "$status" "$got" >&2
        exit 1
    fi
}
expect gxi hello.ss
gxc -exe -o hello hello.ss
expect ./hello
cd /
rm -rf "$dir"
echo "OK $tag"
