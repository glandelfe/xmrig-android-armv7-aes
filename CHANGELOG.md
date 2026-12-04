# Changelog

## 0.1.0-alpha — 2026-12-03

- Added ARM32 AES feature detection using Android auxiliary vector HWCAP2.
- Added ARM NEON AES intrinsics for the RandomX portable path.
- Adjusted ARMv7 compiler flags for ARMv8-A crypto-capable AArch32 CPUs.
- Added Android API 28 / armeabi-v7a build recipe using NDK r27c.
- Added tested Android ARMv7 binary and SHA-256 checksums.
- Documented device test results and known limitations.
- Excluded a legacy builder patch that redirected XMRig developer donations to a hard-coded third-party pool and wallet.
