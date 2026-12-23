# Build Guide

Instructions for building **MiaoReader Plus Mobile English** from source and localized resources.

## Prerequisites
- Python 3.10+
- OpenJDK 17 (`java`, `javac`)
- `apktool` (v3.0.3+)
- `uber-apk-signer` (v1.3.0+)

## Build Steps

1. **Decompile Original APK:**
   ```bash
   apktool d -f -o working/decompiled original/V26.7.0.apk
   ```

2. **Apply Localized Resources:**
   Ensure localized resource translations are placed in `working/decompiled/res/values-en/strings.xml`.

3. **Rebuild APK:**
   ```bash
   apktool b working/decompiled -o dist/MiaoReader-Plus-Mobile-English-V26.7.0.apk
   ```

4. **Align and Sign APK:**
   ```bash
   java -jar uber-apk-signer.jar --apks dist/MiaoReader-Plus-Mobile-English-V26.7.0.apk --out dist/
   ```

5. **Verify Output:**
   Check ZIP integrity and signature validation on:
   `dist/MiaoReader-Plus-Mobile-English-V26.7.0-aligned-debugSigned.apk`
   
6. **Generate Checksum:**
   ```bash
   sha256sum dist/MiaoReader-Plus-Mobile-English-V26.7.0-aligned-debugSigned.apk > dist/SHA256SUMS
   ```
