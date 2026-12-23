# APK Analysis: MiaoReader Plus (`.apk`)

## 1. Package Overview
- **Package Name:** `com.bandbbs.ebook.plus`
- **Application Name:** (Extracted from resources)
- **Version Name:** V26.7.0.o66
- **Version Code:** 261219 (Approximate)
- **Framework/Tech:** Kotlin (Jetpack Compose), Native C/C++ libraries (JNI).
- **Architecture:** Android APK (`armeabi-v7a`, `arm64-v8a`, `x86_64`).

## 2. Technical Stack
The application is a modern native Android app built with **Jetpack Compose** (via Miuix and Glasmio UI libraries).
- **Core Engine:** Kotlin.
- **Native Libraries:** Extensive use of C/C++ libraries for core functionality:
  - `libebook_mobi_jni.so`: Bridge for ebook parsing.
  - `libmobi.so`: MOBI/AZW3 document parsing.
  - `libpqfmfjpxhzqhwydg.so`: Large native module (possibly custom app engine).
- **Embedded Libraries:** Includes high-quality libraries such as `Readium Kotlin Toolkit` (EPUB support), `PDFBox Android` (PDF support), and `Coil` (image loading).

## 3. Translation Strategy
Unlike the previous `.rpk` project (where localization strings were hardcoded in bytecode atoms), this APK follows standard Android localization patterns.

- **Storage:** UI strings are likely stored in `resources.arsc` (compiled Android resources) or within Kotlin code constants.
- **i18n:** Android supports multiple languages via `res/values/strings.xml` and `res/values-en/strings.xml`.
- **Methodology:** 
  1. Decompile the APK using `apktool` (or equivalent tool) to expose resource XMLs.
  2. Locate the default `strings.xml` in `res/values/`.
  3. Create/patch `res/values-en/` to provide English translations.
  4. Repackage the APK and re-sign it.

## 4. Required Tools & Workflow
- **Tools Needed:** `apktool`, `apksigner`, `zipalign`, `java` (for decompilation/rebuilding).
- **Risk:** Standard Android APKs enforce signature verification. Repackaged apps must be signed with a new debug or release key, which might cause conflicts if the app checks its signature at runtime.
- **Strategy:** Prioritize resource patching first. If UI elements are hardcoded in Kotlin logic, `jadx` will be required to locate those constants for potential binary patching.

## 5. Comparison: APK vs. RPK
| Feature | Previous RPK (Wearable) | Current APK (Mobile) |
| :--- | :--- | :--- |
| **Container** | QuickApp / RPK (ZIP) | Android APK (ZIP) |
| **Logic** | QuickJS Bytecode (`.jsc`) | Kotlin / Android Dex (`.dex`) |
| **Strings** | Embedded in Atom Table | `resources.arsc` / XML |
| **Signing** | Looser / Firmware-level | Strict Android Signature |
| **Translation** | Bytecode patching (manual) | Standard Resource XML |
