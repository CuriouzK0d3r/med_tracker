# Publishing MyVytals on F-Droid

F-Droid builds applications from source and does not use the developer's private signing key. This repository is prepared for F-Droid inclusion with:

- A GPL-3.0-or-later `LICENSE` file
- Fastlane metadata under `fastlane/metadata/android/` (`en-US` and `el-GR`), including icon, feature graphic, screenshots, descriptions, and changelog for version code 1
- An Android release build that produces an unsigned APK when `android/key.properties` is absent
- No `INTERNET` permission in the release manifest
- The AGP Dependency Info Block disabled in `android/app/build.gradle.kts`
- A pinned Flutter version via the `flutter@3.50.2` srclib in the prepared build metadata

## Inclusion checklist

1. The GitHub repository must be public and accessible without authentication.
2. The source release must be tagged. This repository uses `v<versionName>`, for example `v1.0.0`.
3. `pubspec.yaml` must contain `version: 1.0.0+1` (version name + version code) and the tag must point to that release commit.
4. Confirm that all artwork/fonts can be redistributed under free licenses. Roboto is Apache-2.0 (see `THIRD_PARTY_NOTICES.md`).
5. Submit the prepared metadata file to F-Droid's `fdroiddata` repository as a merge request:
   - Copy `fdroid/com.medtracker.med_tracker.yml` to `metadata/com.medtracker.med_tracker.yml` in a fork of <https://gitlab.com/fdroid/fdroiddata>.
   - Open a merge request titled `New App: com.medtracker.med_tracker` and follow the template.
   - The metadata uses `UpdateCheckMode: Tags` and `UpdateCheckData` pointing at `pubspec.yaml`, so future releases only need a version bump and a new `v<version>` tag.

The prepared metadata pins the exact commit of the `v1.0.0` tag and the Flutter `3.50.2` release. If you amend the initial commit, update the `commit:` hash in the metadata file.

## Release process

```bash
# 1. Update version in pubspec.yaml, e.g. 1.1.0+2
# 2. Add fastlane/metadata/android/<locale>/changelogs/2.txt
# 3. Run checks
flutter analyze
flutter test

# 4. Commit and tag the release
git add .
git commit -m "Release v1.1.0"
git tag v1.1.0
git push origin main --tags
```

F-Droid's update checker will detect the new tag and open a metadata update merge request automatically.

## Local build without developer signing keys

This mirrors the F-Droid build environment:

```bash
flutter pub get
flutter build apk --release
ls -l build/app/outputs/flutter-apk/app-release.apk
```

If `android/key.properties` is present, the APK is signed with that upload key; otherwise it is unsigned and ready for F-Droid to sign.
