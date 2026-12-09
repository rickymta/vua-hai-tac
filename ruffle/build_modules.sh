#!/bin/sh
# Rebuild patched module SWFs: for every folder ruffle/module-patches/<Module>/, recompile each
# .as file in it into a copy of assets/T9NuoYa/assets/modules/<Module>.swf and write
# ruffle/patched/modules/<Module>.swf. Run from the project root:
#     sh ruffle/build_modules.sh              # every module
#     sh ruffle/build_modules.sh Kitchen ...  # only these modules
# On the server the result goes to /home/pirate/www/T9NuoYa/assets/modules/ (rf/assets is a symlink to it).
#
# Compiling on the module SWF alone is wrong: FFDec cannot see base classes that live in Main.swf
# (PirateMediator, UISprite, PopUpWindow, Proxy...) and writes script initializers without the base
# class, which Ruffle rejects (VerifyError #1024, stack underflow) and the module does not load.
# So this delegates to build_module_with_main.sh, which compiles with Main.swf's ABC merged in
# (the patched Main.swf, so the module sees the Number types of the patched UserData).
set -e
PATCHES=${PATCHES:-ruffle/module-patches}
export MAIN=${MAIN:-ruffle/patched/rf/Main.swf}
if [ $# -gt 0 ]; then MODULES="$*"; else MODULES=$(cd "$PATCHES" && ls -d */ | tr -d /); fi
sh ruffle/build_module_with_main.sh $MODULES
ls -l ${OUTDIR:-ruffle/patched/modules}
