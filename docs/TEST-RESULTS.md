# Test results

## Test device

| Property | Observed value |
|---|---|
| Product | Amlogic `p291_iptv` set-top box |
| Android | Android 9 |
| ABI/userspace | 32-bit ARM |
| CPU | ARM Cortex-A53 |
| CPU cores | 4 |
| RAM | approximately 2 GB |
| CPU crypto feature | AES reported and detected |

## Build artifact

- XMRig version: 6.26.0
- Compiler: Clang 18.0.3
- NDK: r27c, build 12479018
- Target: Android API 28 / armeabi-v7a
- ELF: 32-bit ARM EABI5, PIE
- Dynamic interpreter: `/system/bin/linker`
- SHA-256: `cf99f57aa0a236044a7336621484908a4a76d30d4abe226368a7aeea057ac4d2`

The same SHA-256 was observed for the local artifact and the copy transferred to the Android device.

## AES verification

Observed at runtime:

```text
CPU ARM Cortex-A53 (1) 32-bit AES
```

The generated object code was inspected and ARM AES instructions were present (AESE, AESMC, AESD, AESIMC). This confirms that the AES instruction path was emitted and the runtime feature detection reported AES on the test device. It is not a complete cryptographic correctness or performance certification.

## RandomX test

Observed XMRig output:

- Algorithm: RandomX `rx/0`
- Three CPU threads became ready.
- Fast RandomX dataset allocation failed because of available memory.
- XMRig switched to RandomX slow mode.
- A short connected test received pool jobs.
- Observed short-run peak: approximately 0.95 H/s.
- Captured 60-second average: approximately 0.79–0.81 H/s.

These numbers are specific to the test device and its memory state. The slow mode materially limits performance. They should not be presented as a general benchmark for ARMv7 or Cortex-A53.

## Shares and pool accounting

The log excerpt showed successful TLS connection and repeated `new job` messages, but did **not** contain a `net accepted` or `net rejected` line. The supplied pool dashboard later showed zero workers and 0 H/s. Therefore, no accepted share or credited mining work was verified during the captured test.

## Limitations

- Only one Android 9 / Cortex-A53 device was tested.
- No broad compatibility matrix exists.
- No long-duration thermal or stability test was completed.
- No accepted share was confirmed in the captured evidence.
- RandomX ran in slow mode because the full dataset could not be allocated.
- A short benchmark is not a sustained hashrate guarantee.
