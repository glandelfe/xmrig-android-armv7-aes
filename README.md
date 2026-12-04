# XMRig Android ARMv7 AES (experimental)

> Experimental native Android CLI build of upstream XMRig 6.26.0, patched to expose ARMv8-A AES crypto instructions to the ARMv7/AArch32 RandomX path on compatible hardware.

**Status:** experimental proof of concept. This is a command-line XMRig build, not an APK, Android application, or graphical interface.

## What this project changes

The patch in [patches/armv7-aes-support.patch](patches/armv7-aes-support.patch) contains the four source-file changes used for the tested build:

1. ARM32 AES feature detection through `getauxval(AT_HWCAP2)` / `HWCAP2_AES`.
2. ARM NEON AES encrypt/decrypt intrinsics for RandomX (`AESE`, `AESMC`, `AESD`, `AESIMC`).
3. ARMv7 ABI compiler flags set to `-march=armv8-a+crypto`.
4. Android link-library adjustment required by this build environment.

The build uses the upstream XMRig source at tag `v6.26.0`. The patch is deliberately kept separate so the upstream changes can be reviewed.

## Hardware compatibility — read before use

The binary uses the **32-bit ARM Android ABI (armeabi-v7a)**, but it is **not intended for every ARMv7 CPU**. The tested build enables `armv8-a+crypto`; the target CPU must implement the ARMv8 crypto/AES extension while running an AArch32 userspace.

Tested device:

- Android 9 (API 28)
- Amlogic `p291_iptv` set-top box
- ARM Cortex-A53, 4 cores
- 32-bit ARM userspace
- Approximately 2 GB RAM
- AES reported by the device and detected by XMRig

Do not run this binary on an arbitrary ARMv7 device. An unsupported CPU may terminate it with an illegal-instruction fault. Build a generic non-AES ARMv7 variant separately if your target lacks the required CPU extensions.

## Included files

- `dist/xmrig-armv7-aes` — tested Android ARMv7 executable.
- `dist/SHA256SUMS` — SHA-256 checksum for the executable.
- `patches/armv7-aes-support.patch` — complete source diff against upstream XMRig v6.26.0.
- `xmrig/lib-builder/build.sh` — adapted dependency/build script, defaulting to Android API 28 and armeabi-v7a.
- `build-armv7-aes.sh` — one-command build wrapper.
- `docs/BUILD.md` — build environment and reproducible steps.
- `docs/TEST-RESULTS.md` — measured device and benchmark results.
- `docs/SECURITY-AUDIT.md` — scope, exclusions, and release checks.

## Quick verification

On the Android device, check the executable format and XMRig version:

```sh
file dist/xmrig-armv7-aes
sha256sum dist/xmrig-armv7-aes
```

Transfer the binary to the Android device using your normal authorized deployment method, then run its version/help output before testing. Start with a short local benchmark and monitor device temperature and memory.

## Build

See [docs/BUILD.md](docs/BUILD.md). The build wrapper expects Android NDK r27c, CMake, Git, Make, and the usual Android native build prerequisites.

```sh
export ANDROID_NDK_ROOT=/absolute/path/to/android-ndk-r27c
./build-armv7-aes.sh
```

The script fetches upstream dependency source repositories at the versions declared in the build script. Review those versions and upstream licences before producing a public release.

## Test summary

On the test box, XMRig reported:

- XMRig 6.26.0, Clang 18.0.3
- ARM Cortex-A53, 32-bit AES detected
- RandomX `rx/0`
- RandomX fast dataset allocation failed; XMRig switched to slow mode
- Three-thread short-run peak: approximately 0.95 H/s
- Reported 60-second average during the captured run: approximately 0.79–0.81 H/s

No accepted share was present in the supplied log excerpt. These figures are observations from one device, not a general performance guarantee. See [docs/TEST-RESULTS.md](docs/TEST-RESULTS.md).

## Security and configuration

No wallet address, pool password, private key, or personal mining configuration is included in this repository. Configure XMRig explicitly for your own environment. Do not commit personal wallet settings or device credentials.

A pre-existing builder patch was intentionally excluded after review because it redirected XMRig's developer-donation connection to a different pool and hard-coded a wallet address. Details are in [docs/SECURITY-AUDIT.md](docs/SECURITY-AUDIT.md).

## Upstream and licence

This project is a patch/build recipe for [XMRig](https://github.com/xmrig/xmrig), not an official XMRig release and not affiliated with the XMRig maintainers. XMRig is distributed under GPL-3.0; see [LICENSE](LICENSE). Preserve upstream copyright and licence notices, and verify obligations for any redistribution of binaries and modifications.

## Suggested GitHub release status

Publish initially as **0.1.0-alpha / experimental** only after the release checklist in [docs/SECURITY-AUDIT.md](docs/SECURITY-AUDIT.md) is complete.
