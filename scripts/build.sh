#!/usr/bin/env bash
set -euo pipefail
studio=$(cd "$(dirname "$0")/../../.." && pwd -P)
if [[ -f "$studio/activate.sh" && -f "$studio/environment/tools/run.sh" ]]; then
    export PI_HOME="$studio/environment"
fi
base=${PI_HOME:?Set PI_HOME to the build environment}
[[ -f "$base/tools/run.sh" ]] || { echo "Build environment not found. Set PI_HOME." >&2; exit 1; }
exec bash "$base/tools/run.sh" 'πClideaN' "$(cd "$(dirname "$0")/.." && pwd)" "$@"
