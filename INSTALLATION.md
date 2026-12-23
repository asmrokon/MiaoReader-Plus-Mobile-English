# Installation Instructions

English localization for **MiaoReader Plus** (弦电子书 / `com.bandbbs.ebook.plus`) Android mobile application (version `V26.7.0`).

## ⚠️ Important Compatibility Notice
This mobile APK is designed to connect to and sync books with the Xiaomi Smart Band 10 companion resource package (`MiaoReader-Plus-English-V26.7.0.rpk`). Because custom-built RPK packages require matching package identifiers and compile signatures, ensure you are using the corresponding translated wearable `.rpk` package on your Mi Band 10 if you intend to use book sync and device connection features.

## Prerequisites
- An Android device (Android 8.0 / API 26 or higher).
- Unknown sources / sideloading enabled in your device settings.

## Installation Steps
1. **Backup Data:** If you have an official or previous version of MiaoReader Plus installed, back up any local reading progress or bookmarks if necessary.
2. **Coexistence & Uninstall:** Because this translated APK is signed with a community debug/release key rather than the original developer's private key, **it cannot be installed over the official signed APK**. You must uninstall the official version before installing the localized build.
3. **Download:** Obtain `MiaoReader-Plus-Mobile-English-V26.7.0-aligned-debugSigned.apk` and its SHA-256 checksum from the [Releases](https://github.com/asmrokon/MiaoReader-Plus-Mobile-English/releases) page.
4. **Install:** Open the APK file on your Android device and follow the on-screen prompts to install.
5. **Verify Connection:** Launch the app, grant necessary storage/file permissions, and test book importing, reader settings, and band synchronization.

## Verification
Verify the downloaded APK integrity using the provided SHA-256 checksum before installation:
```bash
sha256sum MiaoReader-Plus-Mobile-English-V26.7.0-aligned-debugSigned.apk
```
