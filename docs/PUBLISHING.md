# Publishing this folder to GitHub

This folder is prepared as a GitHub repository, but it has not been pushed to GitHub and no remote repository has been created.

## Final local review

```sh
cd /home/kali/xmrig-android-armv7-aes-github
find . -maxdepth 4 -type f -not -path './.git/*' -print | sort
sha256sum -c SHA256SUMS
grep -RniE '42uSKvbr|113\\.254\\.123\\.177|46gPyHj|pool\\.hashvault\\.pro' . --exclude='xmrig-armv7-aes'
```

The last command should print no matches. Re-run it after adding any configuration or test logs.

## Create the Git repository

```sh
cd /home/kali/xmrig-android-armv7-aes-github
git init -b main
git add .
git diff --cached --check
git status --short
git commit -m "Initial experimental Android ARMv7 AES support"
```

## Connect a GitHub repository

First create an empty repository on GitHub. Do not initialize it with a README, licence, or .gitignore because those files already exist locally.

Then replace `YOUR_ACCOUNT` and `YOUR_REPOSITORY` with the actual GitHub account and repository name:

```sh
git remote add origin https://github.com/YOUR_ACCOUNT/YOUR_REPOSITORY.git
git push -u origin main
```

## Suggested release

Use tag `v0.1.0-alpha`. Describe it as an experimental build for Android 9 / 32-bit ARM devices whose CPU supports ARMv8 AES crypto instructions. Do not advertise it as compatible with every ARMv7 device or as a proven high-performance miner.

Attach the binary only after rebuilding from a clean checkout and completing the security checklist in `SECURITY-AUDIT.md`. Publish the matching SHA-256 checksum alongside it.
