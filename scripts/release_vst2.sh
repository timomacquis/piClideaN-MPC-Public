#!/usr/bin/env bash
# πClideaN: tests, ARMv7 build + skin, Akai SDK folder, ZIP, optional installation in VST2 Plugins.
# Called by scripts/build.sh. Uses the author's shared tools (../Outils), which are not in this repository.
# SKIP_BUILD=1: installs the folder already assembled (build/vst2).
set -euo pipefail
cd "$(dirname "$0")/.."
VER=$(python3 -c "import sys;sys.path.insert(0,'scripts');from project_config import VERSION;print(VERSION)")
FOLDER=$(python3 -c "import sys;sys.path.insert(0,'scripts');from project_config import FOLDER;print(FOLDER)")
step(){ echo; echo "=== $* ==="; }
if [ "${SKIP_BUILD:-0}" != 1 ]; then
  step "1/4 PC tests"
  for t in test_mod test_variations134 test_ui_evolution test_count_in test_polymeter test_native_programs test_groove142 test_pattern_bank; do
    echo "-- $t"; bash "scripts/$t.sh" > "/tmp/picn_$t.log" 2>&1 || { tail -20 "/tmp/picn_$t.log"; exit 1; }; tail -1 "/tmp/picn_$t.log"
  done
  step "2/4 compilation ARMv7 + skin"; rm -rf build/skin-tmp*; [ -d build/skin ] && mv build/skin "build/skin-tmp$$"; python3 scripts/build.py
  step "3/4 SDK folder + ZIP"
  python3 ../Outils/make_vst2_folder.py --manifest scripts/plugin.base.json --version "$VER" --so build/piclidean_mpc.so \
    --skin "build/skin/$FOLDER" --out build/vst2 --zip "dist/piClideaN-$VER-vst2-armv7.zip" \
    --extra LICENSE=licenses/LICENSE --extra THIRD_PARTY.md=licenses/THIRD_PARTY.md
fi
[ "${NO_DEPLOY:-0}" = 1 ] && { echo "NO_DEPLOY=1: not installed."; exit 0; }
step "4/4 installation in VST2 Plugins"
bash ../Outils/deploy_vst2.sh "build/vst2/$FOLDER"
