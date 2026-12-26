set -euo pipefail
[[ ${PI_STAGE:-} == "$PWD" ]] || { echo "Use bash scripts/build.sh" >&2; exit 2; }
python3 scripts/build.py --params-only
NO_DEPLOY=1 bash scripts/release_vst2.sh
if [[ $1 == --gen1 ]]; then exit 0; fi
P=$PWD
VER=$(python3 -c "import sys;sys.path.insert(0,'scripts');from project_config import VERSION;print(VERSION)")
FOLDER=$(python3 -c "import sys;sys.path.insert(0,'scripts');from project_config import FOLDER;print(FOLDER)")
step(){ echo; echo "=== $* ==="; }
A32="piClideaN-$VER-vst2-armv7.zip"; A64="piClideaN-$VER-vst2-aarch64.zip"; REL="$P/Releases/$VER"
  step "B. Gen2 ARM64 : build ($PICN_AARCH64_SYSROOT)"; python3 scripts/build_aarch64.py
  step "C. Gen2 ARM64 : SDK folder"
  python3 ../Outils/make_vst2_folder.py --arch arm64 --manifest scripts/plugin.base.json --version "$VER" \
    --so build/aarch64/piclidean_mpc.so --skin "build/aarch64/skin/$FOLDER" --out build/vst2-aarch64 --zip "dist/$A64" \
    --extra LICENSE=licenses/LICENSE --extra THIRD_PARTY.md=licenses/THIRD_PARTY.md
SDK="piClideaN-$VER-mpc-sdk.zip"
[ "${SKIP_BUILD:-0}" = 1 ] && [ -f "dist/$SDK" ] || python3 ../Outils/make_sdk_zip.py merge --zip32 "dist/$A32" --zip64 "dist/$A64" --out build/sdk --zip "dist/$SDK"
