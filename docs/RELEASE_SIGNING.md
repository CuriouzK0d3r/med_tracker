# Release signing

This document explains how to create a release keystore for direct APK/AAB releases (for example, GitHub releases or Google Play). F-Droid builds and signs its own APKs from source and does not need these credentials; see [F-DROID.md](F-DROID.md).

Never commit `android/key.properties`, keystores, passwords, or other secrets. They are ignored by `.gitignore`, but keep backups in a secure password manager or encrypted storage outside the repository.

## 1. Create a keystore (if you don't have one)

Requires a Java JDK (for `keytool`).

```bash
keytool -genkeypair -v \
  -keystore android/app/upload-keystore.jks \
  -alias upload \
  -keyalg RSA -keysize 2048 -validity 10000
```

Keep the resulting `.jks` file and passwords private.

## 2. Create `android/key.properties`

You can generate it interactively (passwords are hidden):

```bash
./scripts/create_key_properties.sh
```

Or create `android/key.properties` manually:

```properties
storeFile=app/upload-keystore.jks
storePassword=YOUR_STORE_PASSWORD
keyAlias=upload
keyPassword=YOUR_KEY_PASSWORD
```

`storeFile` is relative to the `android/` directory unless an absolute path is used.

For CI, set `KEYSTORE_FILE`, `KEYSTORE_PASSWORD`, `KEY_ALIAS`, and `KEY_PASSWORD` as secret environment variables and run the helper script.

## 3. Build a signed release

```bash
flutter build apk --release
flutter build appbundle --release
```

Outputs:

- `build/app/outputs/flutter-apk/app-release.apk`
- `build/app/outputs/bundle/release/app-release.aab`

If `android/key.properties` is missing or incomplete, the Android Gradle build leaves the release APK unsigned instead of silently falling back to a debug key. That behavior is intentional and is also required for F-Droid builds.

## Security notes

- Keep keystores and passwords in a secure secret store (CI secrets, OS keychain, encrypted backup).
- Avoid printing secrets in CI logs.
- If a key is ever exposed, rotate it according to the distribution platform's guidance.
