# MiaoReader Plus Mobile English

Unofficial community English localization project for the **MiaoReader Plus** Android mobile application (version `V26.7.0`).

> **Disclaimer:** This is an unofficial community localization project. It is not affiliated with, endorsed by, or supported by the original MiaoReader Plus developers. Original binaries, signing keys, and temporary build artifacts are excluded from version control.

## Project Purpose

Prepare, analyze, translate, rebuild, and verify an English localization of the MiaoReader Plus Android mobile app (`V26.7.0.apk`), reusing documentation practices, verification discipline, and domain terminology learned from the earlier Xiaomi Smart Band 10 (`.rpk`) localization while treating the Android `.apk` as a fundamentally different package format.

## Current Status

- **Stage:** Stage 4 complete — English localization completed, rebuilt, signed, and released.
- **APK Analysis / Translation:** Completed. Localization performed via Android `strings.xml` resource patching.
- **Release Status:** Published (v26.7.0-en.1).

## Original Target Binary

- **Source Path:** `/home/spook/Downloads/V26.7.0/V26.7.0.apk`
- **Local Copy (untracked):** `original/V26.7.0.apk`
- **Size:** `18,965,723` bytes (~18.09 MB)
- **SHA-256:** `1028f5100e7536065d015f16b6f32f2d419047300341fa1f9bfcd521ac3e503f`
- **Container Type:** ZIP archive (`compression method=store`)

## Project Structure

```text
MiaoReader-Plus-Mobile-English/
├── original/       # Original unmodified APK (gitignored)
├── research/       # Package analysis and reverse-engineering notes
├── scripts/        # Extraction, patching, rebuilding, and verification scripts
├── translations/   # Source translation resources and mappings
├── working/        # Temporary unpacked build workspace (gitignored)
├── dist/           # Built output artifacts (gitignored)
├── docs/           # Technical documentation
├── tests/          # Verification scripts
├── .gitignore
└── README.md
```

## Build from Source

To reproduce this localization:

1. **Install Dependencies:**
   - [Java JDK 17+](https://adoptium.net/)
   - [Apktool](https://github.com/iBotPeaches/Apktool)
   - [uber-apk-signer](https://github.com/patrickfav/uber-apk-signer)

2. **Setup:**
   Place your original `V26.7.0.apk` in the `original/` directory.

3. **Execution:**
   Run the build script to automate the decompilation, resource patching, and rebuilding process:
   ```bash
   ./scripts/build.sh
   ```

4. **Signing:**
   The script will produce an unsigned APK in `dist/`. Sign it using your preferred keystore or the `uber-apk-signer` tool.

5. **Verification:**
   Run the verification script to ensure your build integrity:
   ```bash
   ./tests/verify.sh
   ```

## Attribution

Related upstream projects identified from the previous wearable localization (`MiaoReader-English`):

- **Original MiaoReader Project:** [BandBBS-Vela-Dev/com.bandbbs.ebook](https://github.com/BandBBS-Vela-Dev/com.bandbbs.ebook) (maintainer: 爅峫 / Moye)
- **Maintained Derivative (弦电子书 / MiaoReader Plus):** [youshen2/com.bandbbs.ebook](https://github.com/youshen2/com.bandbbs.ebook) (maintainer: 洛汐 / youshen2)
- **Previous Wearable Localization:** [asmrokon/MiaoReader-Plus-English](https://github.com/asmrokon/MiaoReader-Plus-English) (local workspace: `~/Projects/MiaoReader-English`)
