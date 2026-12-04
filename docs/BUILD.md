# Build instructions

## Target

- Android API: 28 (Android 9)
- ABI: `armeabi-v7a`
- CPU code generation: `-march=armv8-a+crypto`
- Upstream miner: XMRig `v6.26.0`
- NDK used for the recorded binary: Android NDK r27c (revision/build 12479018)
- Compiler reported by XMRig: Clang 18.0.3

**Important:** armeabi-v7a describes the 32-bit Android ABI, not a guarantee that every ARMv7 CPU supports the ARMv8 crypto instructions enabled by this build. Use only on CPUs with the required AES extension.

## Host prerequisites

On a Debian/Kali-like build host, install the normal native build tools:

```sh
sudo apt update
sudo apt install -y git make cmake ninja-build python3 perl pkg-config autoconf automake libtool
```

Install Android NDK r27c from the official Android developer distribution. Set its absolute path:

```sh
export ANDROID_NDK_ROOT="$HOME/Android/Sdk/ndk/27.2.12479018"
export ANDROID_HOME="$HOME/Android/Sdk"
```

Adjust the paths to match the actual installation. Do not assume the example NDK directory exists.

## Rebuild

From the repository root:

```sh
chmod +x build-armv7-aes.sh xmrig/lib-builder/build.sh
./build-armv7-aes.sh
```

The wrapper runs the dependency and XMRig build steps for the ARMv7 ABI, then copies the executable to `dist/xmrig-armv7-aes` and refreshes `dist/SHA256SUMS`.

The underlying builder fetches these dependency versions (as set in `xmrig/lib-builder/build.sh`):

- libuv `v1.53.0`
- hwloc `v2.15`
- OpenSSL `3.6.5`
- XMRig `v6.26.0`

The source patch is applied to the XMRig checkout at build time. The build directory is created under `xmrig/lib-builder/build/`.

## Override build settings

The builder supports environment overrides. For example:

```sh
ANDROID_API=28 ABIS=armeabi-v7a JOBS=4 ./build-armv7-aes.sh
```

Do not change `ABIS` to a different ABI without reviewing the ARM-specific patch and compiler flags. This patch is specifically for the 32-bit ARM target.

## Output verification

```sh
file dist/xmrig-armv7-aes
sha256sum -c dist/SHA256SUMS
```

Expected output format for the tested binary: 32-bit LSB ARM EABI5 PIE executable, Android interpreter `/system/bin/linker`, Android API 28.

## Reproducibility notes

The checked-in binary is the exact tested artifact from the local build. Rebuilding may produce a different SHA-256 due to toolchain, dependency, timestamps, or build-environment differences. Record the NDK revision, compiler version, source commit, dependency versions, and resulting checksum for each release.

Do not include the local `build/` directory or cached dependency trees in Git. They are generated files and can be several gigabytes.
