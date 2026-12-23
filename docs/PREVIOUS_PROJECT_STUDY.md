# Previous Project Study: MiaoReader-English (`.rpk`)

Reference notes distilled from `~/Projects/MiaoReader-English` (Xiaomi Smart Band 10 / VelaOS QuickApp `.rpk` localization, version `V26.7.0.o66`).

> **Important Distinction:** The previous package is a QuickApp/VelaOS `.rpk` containing QuickJS `.jsc` bytecode. The new target (`V26.7.0.apk`) is an Android application package. Do **not** assume the `.jsc` patching or `META-INF/CERT/hash.json` rebuilding techniques apply to the Android APK.

## 1. Key Findings from Previous Project

- **Location:** `~/Projects/MiaoReader-English/`
- **Original Package:** `original/com.bandbbs.ebook.plus.release.V26.7.0.o66.rpk` (~689.4 KB)
- **Built Output:** `dist/MiaoReader-Plus-English-V26.7.0.rpk` (~1.2 MB)
- **Git History:** 6 commits (latest: `fde2b3e docs: prepare public release documentation, AGPL-3.0 licensing, attribution, and SHA256SUMS`)
- **Reported Build Metrics (`BUILD_REPORT.md`):**
  - 42 / 42 `.jsc` bytecode modules parsed and patched (`app.jsc` + 41 page modules under `pages/`).
    - *(Note: The Stage 1 prompt recalled 43 modules; `BUILD_REPORT.md` explicitly records 42 `.jsc` files.)*
  - 11,997 total atoms audited across all `.jsc` files.
  - 631 Chinese bytecode string atoms translated (plus `manifest.json`, `manifest-watch.json`, and `i18n/en.json`).
  - 0 user-facing Chinese UI strings remaining (4 unique internal QuickApp ViewModel console warning strings — 164 occurrences — intentionally left untouched).
  - Exact 218-entry `STORE` ZIP structure preserved.
  - 163 / 163 SHA-256 digests in `META-INF/CERT/hash.json` regenerated and verified with 0 mismatches.
  - Live Mi Band 10 runtime testing was noted as pending (no physical device/emulator in headless Linux).

## 2. Reusable Assets & Methodology

### Existing Scripts (RPK-specific, reference only)
- `translate_jsc.py` — ULEB128 reader/writer, `TRANSLATIONS` dictionary (glossary of MiaoReader+ Chinese-to-English UI terminology), and `.jsc` atom table patcher.
- `rebuild_rpk.py` — SHA-256 recalculation, `META-INF/CERT` repacking, and `ZIP_STORED` `.rpk` builder.
- `verify_build.py` — Independent ZIP integrity check (`testzip()`), `hash.json` digest verification, and `.jsc` atom re-parsing/CJK audit.

### Directly Reusable for Mobile Project
- **UI Glossary / Terminology:** The `TRANSLATIONS` mapping in `translate_jsc.py` (Bookshelf, Reading Settings, Chapter Turn, Sync Progress, Storage Mgmt, Bookmarks, etc.) provides consistent English naming across wearable and mobile editions.
- **Documentation & Governance Structure:** Separation of `ATTRIBUTION.md`, `BUILD_REPORT.md`, `PACKAGE_ANALYSIS.md`, `TRANSLATION_AUDIT.md`, `SHA256SUMS`, and honest reporting of verification limits (static checks vs. device testing).
- **Verification Discipline:** Keep original binaries untouched; validate round-trip integrity before patching; exclude internal framework warnings, API keys, routes, and dictionaries from translation; clearly distinguish checksum updates from cryptographic signing.
- **Saved Hermes Skill:** `quickjs-rpk-localization` (captures the `.rpk`/`.jsc` workflow for future wearable tasks).

## 3. Problems Encountered & How They Were Solved
1. **Hardcoded UI strings in compiled bytecode:** External `i18n/` files only held sample strings (`你好` / `hello`). Solved by writing an exact Python QuickJS atom table parser/patcher with ULEB128 length recalculation while leaving bytecode instructions untouched.
2. **Framework console warnings mixed with UI atoms:** 4 internal rspack/QuickApp VM validation strings remained in Chinese to avoid altering framework behavior.
3. **Functional IME dictionaries:** Chinese/Japanese word lists under `components/InputMethod/assets/dictionary/` were preserved to avoid breaking keyboard input.
4. **Integrity manifest (`META-INF/CERT/hash.json`):** Any file modification broke stored SHA-256 digests. Solved by recomputing and updating `hash.json` digests (explicitly documented as checksum regeneration, not cryptographic re-signing).
5. **No `qjs`/`qjsc` binaries installed:** Solved by verifying 100% byte-for-byte identical round-trip parsing in Python prior to patching.
6. **No physical wearable device:** Solved by completing full static verification and marking the release as a prerelease pending hardware testing.
