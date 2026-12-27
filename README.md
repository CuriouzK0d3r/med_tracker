# MyVytals

MyVytals is a private, offline Flutter health tracker for medications, blood sugar, blood pressure, and body weight. It is available in English and Greek and is designed for F-Droid and other free-software Android distributions.

## Features

- **Medications**: add, edit, and track medications with dosage, frequency, notes, and scheduled reminders
- **Blood sugar**: log fasting, before/after meal, bedtime, and random readings with notes
- **Blood pressure**: record systolic, diastolic, heart rate, and measurement context
- **Weight**: track weight in kg, g, lb, or stone
- **Charts and statistics**: review trends, averages, ranges, and reading distributions
- **PDF export**: export each data type as a PDF report and share it with any compatible app
- **Localization**: English and Greek
- **Light and dark themes**

## Privacy

- All data is stored locally in an on-device SQLite database
- The app has no accounts, ads, analytics, or tracking
- The release Android manifest does not request internet access
- Android cloud backup is disabled for the app's health data

## Development

Requirements:

- Flutter 3.50.2 (stable channel) / Dart 3.14
- Android SDK with compile SDK 37 and NDK 28.2.13676358
- Java 17

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```

### Project layout

```
lib/
  l10n/        English and Greek ARB files and generated localizations
  models/      Data models
  screens/     App screens
  services/    SQLite, providers, notifications, and PDF export
  theme/       Design tokens and colors
  widgets/     Reusable UI components
android/       Android runner and Gradle configuration
fastlane/      F-Droid / Fastlane store metadata, graphics, and changelogs
fdroid/        Prepared fdroiddata build metadata for submission
test/          Unit and widget tests
integration_test/ Screenshot and integration tests
```

### Store screenshots

```bash
SHOT_DIR=build/screenshots flutter drive \
  --driver=test_driver/integration_test.dart \
  --target=integration_test/store_screenshots_test.dart
```

## Release signing

Release builds are signed automatically when `android/key.properties` and the referenced keystore exist. Without them, the Android release APK is left unsigned so F-Droid's buildserver can sign it. Never commit keystores or `key.properties`.

See [docs/RELEASE_SIGNING.md](docs/RELEASE_SIGNING.md) and [docs/F-DROID.md](docs/F-DROID.md).

## F-Droid

The repository includes Fastlane metadata under `fastlane/metadata/android/` and a prepared build recipe in `fdroid/com.medtracker.med_tracker.yml` for submission to the F-Droid `fdroiddata` repository. See [docs/F-DROID.md](docs/F-DROID.md).

## License

MyVytals is free software: you can redistribute it and/or modify it under the terms of the GNU General Public License as published by the Free Software Foundation, either version 3 of the License, or (at your option) any later version.

See [LICENSE](LICENSE) for the full license text. Third-party asset notices are in [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).
