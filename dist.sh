#!/usr/bin/env bash
set -euo pipefail

APP_NAME="zigcli"
VERSION="0.1.0"
OUT_DIR="dist"

targets=(
    "x86_64-linux-gnu"
    "aarch64-linux-gnu"
    "x86_64-windows-gnu"
    "aarch64-windows-gnu"
    "x86_64-macos-none"
    "aarch64-macos-none"
)

echo "Building ${APP_NAME} v${VERSION} for all platforms..."
rm -rf "${OUT_DIR}"
mkdir -p "${OUT_DIR}"

for target in "${targets[@]}"; do
    echo "  → ${target}"
    zig build -Dtarget="${target}" -Doptimize=ReleaseFast --prefix "${OUT_DIR}/${target}"
done

echo ""
echo "Done. Artifacts in ${OUT_DIR}/:"
ls -1 "${OUT_DIR}"
