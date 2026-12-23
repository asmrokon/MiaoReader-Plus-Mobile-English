#!/bin/bash
# MiaoReader Plus Mobile English - Build Script
set -e
# 1. Decompile
apktool d -f -o working/decompiled original/V26.7.0.apk
# 2. Patch resources
mkdir -p working/decompiled/res/values-en
cp translations/values-en/strings.xml working/decompiled/res/values-en/strings.xml
# 3. Rebuild
apktool b working/decompiled -o dist/MiaoReader-Plus-Mobile-English-V26.7.0-unsigned.apk
