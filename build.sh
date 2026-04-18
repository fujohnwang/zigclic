#!/usr/bin/env bash
set -euo pipefail

APP_NAME="zigcli"
VERSION="0.1.0"
OUT_DIR="dist"

# target format: <arch>-<os>[.os_ver]-<abi>[.abi_ver]
# Windows: .win7 / .win10 / .win11 etc.
# macOS:   .12.0.0 (Monterey) / .13.0.0 (Ventura) / .14.0.0 (Sonoma)
# Linux:   glibc version after abi, e.g. gnu.2.17 (CentOS 7+)
targets=(
    "x86_64-linux-gnu.2.17"
    "aarch64-linux-gnu.2.17"
    "x86_64-windows.win7-gnu"
    "aarch64-windows.win10-gnu"
    "x86_64-macos.12.0.0-none"
    "aarch64-macos.12.0.0-none"
)

echo "Building ${APP_NAME} v${VERSION} for all platforms..."
rm -rf "${OUT_DIR}" 2>/dev/null || { chmod -R u+rwx "${OUT_DIR}" && rm -rf "${OUT_DIR}"; }
mkdir -p "${OUT_DIR}"

for target in "${targets[@]}"; do
    echo "  → ${target}"
    zig build -Dtarget="${target}" -Doptimize=ReleaseFast --prefix "${OUT_DIR}/${target}"
done

echo ""
echo "Done. Artifacts in ${OUT_DIR}/:"
ls -1 "${OUT_DIR}"
