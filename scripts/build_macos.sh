#!/bin/bash
# Build the native AppKit bundle. See docs/development/targets/macos_development.rst.
set -euo pipefail

root=$(cd "$(dirname "$0")/.." && pwd)
target=${1:-universal}
case "$target" in
    universal) arch="arm64;x86_64" ;;
    arm64|x86_64) arch="$target" ;;
    *) echo "Usage: $0 [universal|arm64|x86_64] [CMake options...]" >&2; exit 2 ;;
esac
if [[ $# -gt 0 ]]; then
    shift
fi
build="$root/build/macos-$target"
cmake -S "$root" -B "$build" -G Ninja \
    -DCMAKE_OSX_SYSROOT=macosx -DCMAKE_OSX_DEPLOYMENT_TARGET=11.0 \
    -DCMAKE_OSX_ARCHITECTURES="$arch" -DCMAKE_BUILD_TYPE=Release "$@"
cmake --build "$build" --target navit --parallel 8
