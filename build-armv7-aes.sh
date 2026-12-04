#!/usr/bin/env bash
set -euo pipefail
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT_DIR/xmrig/lib-builder"
./build.sh libuv hwloc openssl xmrig
mkdir -p "$ROOT_DIR/dist"
cp build/src/xmrig/build/armeabi-v7a/xmrig "$ROOT_DIR/dist/xmrig-armv7-aes"
sha256sum "$ROOT_DIR/dist/xmrig-armv7-aes" | tee "$ROOT_DIR/dist/SHA256SUMS"
echo "Build finished: $ROOT_DIR/dist/xmrig-armv7-aes"
