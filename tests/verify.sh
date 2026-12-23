#!/bin/bash
# Verify integrity
echo "Verifying ZIP integrity..."
python3 -c 'import zipfile; z = zipfile.ZipFile("dist/MiaoReader-Plus-Mobile-English-V26.7.0-unsigned.apk"); print("TestZip:", z.testzip());'
