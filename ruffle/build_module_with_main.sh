#!/bin/sh
# Like build_modules.sh, but for module classes whose superclass lives in Main.swf
# (PopUpWindow, Proxy, PirateMediator...). FFDec cannot see those superclasses when it compiles
# against the module alone, and writes a broken script initializer (Ruffle: "VerifyError: Error #1024:
# Stack underflow" when the class loads). So: put Main.swf's ABC in front of the module's ABC,
# recompile there, then graft only the module's ABC back into the original module SWF.
#     sh ruffle/build_module_with_main.sh DepositPlanModule [...]
set -e
FFDEC=${FFDEC:-Tool/ffdec/ffdec-cli.exe}
SRC=${SRC:-assets/T9NuoYa/assets/modules}
MAIN=${MAIN:-assets/T9NuoYa/Main.swf}
PATCHES=${PATCHES:-ruffle/module-patches}
OUTDIR=${OUTDIR:-ruffle/patched/modules}
PY=${PY:-python}
TMP=${TMPDIR:-/tmp}/vht_modbuild.$$
mkdir -p "$OUTDIR" "$TMP"
for m in "$@"; do
    ARGS=""
    for f in $(cd "$PATCHES/$m" && find . -name '*.as' | sed 's#^\./##' | sort); do
        cls=$(echo "${f%.as}" | tr / .)
        ARGS="$ARGS $cls $PATCHES/$m/$f"
    done
    echo "$m:$(echo "$ARGS" | awk '{for(i=1;i<=NF;i+=2) printf " %s", $i}')"
    "$PY" ruffle/swf_abc.py merge "$SRC/$m.swf" "$MAIN" "$TMP/$m.combined.swf"
    "$FFDEC" -replace "$TMP/$m.combined.swf" "$TMP/$m.patched.swf" $ARGS 2>&1 | grep -v 'EXPERIMENTAL\|^Replacing' || true
    test -s "$TMP/$m.patched.swf"
    "$PY" ruffle/swf_abc.py graft "$SRC/$m.swf" "$TMP/$m.patched.swf" "$OUTDIR/$m.swf"
done
rm -rf "$TMP"
