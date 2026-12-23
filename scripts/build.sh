#!/bin/bash
# MiaoReader Plus Mobile English - Reproducible Build Script
set -e

# Configuration
APK_ORIGINAL="original/V26.7.0.apk"
APK_UNSIGNED="dist/MiaoReader-Plus-Mobile-English-V26.7.0-unsigned.apk"
APK_SIGNED="dist/MiaoReader-Plus-Mobile-English-V26.7.0-aligned-debugSigned.apk"
DECOMPILED="working/decompiled"

# Check dependencies
if ! command -v apktool &> /dev/null; then echo "apktool not found"; exit 1; fi

# 1. Clean workspace
rm -rf "$DECOMPILED"
mkdir -p dist

# 2. Decompile
echo "Decompiling original APK..."
apktool d -f -o "$DECOMPILED" "$APK_ORIGINAL"

# 3. Patch resources
echo "Injecting English translations..."
mkdir -p "$DECOMPILED/res/values-en"
cp translations/values-en/strings.xml "$DECOMPILED/res/values-en/strings.xml"

# 4. Rebuild
echo "Rebuilding APK..."
apktool b "$DECOMPILED" -o "$APK_UNSIGNED"

# 5. Sign and Align (using local uber-apk-signer if available or system tool)
# We assume the environment has uber-apk-signer available. 
# For true reproducibility, the user should provide the path.
echo "Signing and aligning APK..."
java -jar uber-apk-signer.jar --apks "$APK_UNSIGNED" --out dist/

echo "Build complete: $APK_SIGNED"
