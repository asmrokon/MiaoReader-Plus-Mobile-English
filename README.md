# MiaoReader Plus Mobile English

Unofficial community English localization project for the **MiaoReader Plus** Android mobile application (version `V26.7.0`).

> **Disclaimer:** This is an unofficial community localization project. It is not affiliated with, endorsed by, or supported by the original MiaoReader Plus developers. Original binaries, signing keys, and temporary build artifacts are excluded from version control.

## Project Purpose

Prepare, analyze, translate, rebuild, and verify an English localization of the MiaoReader Plus Android mobile app (`V26.7.0.apk`), reusing documentation practices, verification discipline, and domain terminology learned from the earlier Xiaomi Smart Band 10 (`.rpk`) localization while treating the Android `.apk` as a fundamentally different package format.

## Current Status

- **Stage:** Stage 1 complete — Previous `.rpk` project studied, workspace initialized, original mobile APK staged locally (ignored by Git).
- **APK Analysis / Translation:** Not started yet. No technical claims about the APK's internal structure or localization mechanism are made until Stage 2 inspection.
- **Release Status:** No APK built or published.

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
├── research/       # Package analysis and reverse-engineering notes (Stage 2+)
├── scripts/        # Extraction, translation, rebuild, and verification scripts
├── translations/   # String inventories, glossaries, and translation mappings
├── working/        # Temporary unpacked/modified build workspace (gitignored)
├── dist/           # Built output artifacts and checksums (gitignored)
├── docs/           # Project documentation and previous RPK study notes
├── tests/          # Automated integrity and verification checks
├── .gitignore
└── README.md
```

## Attribution

Related upstream projects identified from the previous wearable localization (`MiaoReader-English`):

- **Original MiaoReader Project:** [BandBBS-Vela-Dev/com.bandbbs.ebook](https://github.com/BandBBS-Vela-Dev/com.bandbbs.ebook) (maintainer: 爅峫 / Moye)
- **Maintained Derivative (弦电子书 / MiaoReader Plus):** [youshen2/com.bandbbs.ebook](https://github.com/youshen2/com.bandbbs.ebook) (maintainer: 洛汐 / youshen2)
- **Previous Wearable Localization:** [asmrokon/MiaoReader-Plus-English](https://github.com/asmrokon/MiaoReader-Plus-English) (local workspace: `~/Projects/MiaoReader-English`)
