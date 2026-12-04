# Security audit and release checklist

## Scope

This review covered the local XMRig v6.26.0 source working-tree diff, the produced executable's identifying strings, and the existing Android builder's patch file. It was a focused release-safety review, **not** a full independent source audit, reproducible-build attestation, or malware certification.

## Important finding: excluded legacy patch

The pre-existing file `xmrig-for-android/xmrig/lib-builder/xmrig.patch` modifies XMRig's `DonateStrategy.cpp`. It changes the normal XMRig developer-donation host and hard-codes a different pool host plus a Monero wallet address.

That patch is **not included** in this release folder and is **not applied** by the sanitized build script here. The build script in this project applies only `patches/armv7-aes-support.patch`.

The tested binary's string table contained the upstream XMRig donation host strings and did not show the alternate pool hostname or hard-coded address from the excluded patch. The checked-out `DonateStrategy.cpp` also matched the upstream v6.26.0 donation endpoints at the time of inspection. A strings check alone cannot prove the absence of all unwanted behavior; inspect source and network behavior before any public release.

## Changes included

The published source patch contains only these four files:

- `CMakeLists.txt`
- `cmake/flags.cmake`
- `src/backend/cpu/platform/BasicCpuInfo_arm_unix.cpp`
- `src/crypto/randomx/intrin_portable.h`

No wallet, pool endpoint, pool password, device IP, ADB credentials, or persistence mechanism is part of this patch.

## Release checklist

Before pushing to a public GitHub repository:

- [ ] Review every line of `patches/armv7-aes-support.patch`.
- [ ] Confirm the legacy donation-redirection patch remains excluded.
- [ ] Build from a fresh upstream XMRig v6.26.0 checkout using the included script.
- [ ] Compare the rebuilt binary's strings and dynamic dependencies against the expected build.
- [ ] Test on at least one device with ARMv8 AES crypto extensions and one unsupported device/build configuration.
- [ ] Run a sustained thermal/stability test with temperature limits appropriate to the hardware.
- [ ] Verify the exact Android API and NDK requirements.
- [ ] Recheck GPL-3.0 obligations and preserve upstream notices.
- [ ] Confirm no personal wallet addresses, credentials, local paths, or device identifiers are committed.
- [ ] Generate fresh checksums for the release artifact.
- [ ] Label the release experimental until compatibility and performance are independently reproduced.

## Public repository hygiene

Do not commit:

- local build directories or downloaded dependency caches;
- personal XMRig configuration files;
- wallet addresses if they are personal;
- pool passwords, API tokens, private keys, or ADB credentials;
- device-specific logs containing public IPs or identifiers;
- the excluded legacy donation-redirection patch.

## Security contact

Until a dedicated security policy and contact address are configured, report issues through private GitHub Security Advisories where available rather than publishing exploit details in public issue threads.
