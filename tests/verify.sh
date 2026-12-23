#!/bin/bash
# MiaoReader Plus Mobile English - Integrity Verification
EXPECTED_SHA="e97bab79c0d5bee1b3ea05be83ee528f4872319f15fee14ee57f9a8c525218b5"
APK_FILE="dist/MiaoReader-Plus-Mobile-English-V26.7.0-aligned-debugSigned.apk"

if [ ! -f "$APK_FILE" ]; then
    echo "Error: $APK_FILE not found."
    exit 1
fi

ACTUAL_SHA=$(sha256sum "$APK_FILE" | cut -d ' ' -f 1)

if [ "$ACTUAL_SHA" == "$EXPECTED_SHA" ]; then
    echo "Verification SUCCESS: SHA-256 matches."
else
    echo "Verification FAILED: SHA-256 mismatch."
    echo "Expected: $EXPECTED_SHA"
    echo "Actual:   $ACTUAL_SHA"
    exit 1
fi
