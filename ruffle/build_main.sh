#!/bin/sh
# Rebuild ruffle/patched/rf/Main.swf: the original Main.swf with every class under
# ruffle/patches/ recompiled in (FFDec "-replace"). Run from the project root:
#     sh ruffle/build_main.sh [output.swf]
set -e
OUT=${1:-ruffle/patched/rf/Main.swf}
FFDEC=${FFDEC:-Tool/ffdec/ffdec-cli.exe}
ARGS=""
PATCHES=${PATCHES:-ruffle/patches}
for f in $(cd "$PATCHES" && find . -name '*.as' | sed 's#^\./##' | sort); do
    cls=$(echo "${f%.as}" | tr / .)
    ARGS="$ARGS $cls $PATCHES/$f"
done
echo "patched classes:$(echo "$ARGS" | awk '{for(i=1;i<=NF;i+=2) printf " %s", $i}')"
mkdir -p "$(dirname "$OUT")"
"$FFDEC" -replace assets/T9NuoYa/Main.swf "$OUT" $ARGS 2>&1 | grep -v 'EXPERIMENTAL\|^Replacing' || true
test -s "$OUT" && ls -l "$OUT"
