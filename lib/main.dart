# Musfiq Islamic App

A simple, ad-free Flutter starter project for an Android Islamic companion app.

## Current starter features
- Soft green, no-gradient interface
- Home screen and bottom navigation
- Quran, prayer, calendar and dua sections
- Manual language selection: English, Bengali and Arabic
- No advertising SDKs and no paid-subscription code

## Important: not a finished religious reference app
This starter deliberately does **not** invent Quran text, prayer times, Hijri dates or Azan audio.
Before public release, add and verify:
1. Complete Quran text from a trusted, appropriately licensed source.
2. Bengali/other-language translation and pronunciation reviewed by qualified references.
3. Recitation audio from a source that permits redistribution or streaming.
4. Location-based prayer calculations with a selectable calculation method and local Asr convention.
5. Local notifications and user-controlled Azan settings.
6. Hijri calendar handling that explains local moon-sighting differences.
7. Privacy policy and permission disclosures if location/notifications are added.

The current language picker is manual. Automatic device-locale detection and broader translations are still to be implemented.

## Build
Install Flutter SDK on a computer or use a trusted cloud Flutter build service.
Then run:

```bash
flutter pub get
flutter analyze
flutter run
flutter build apk --release
```

The APK will be created at:
`build/app/outputs/flutter-apk/app-release.apk`

## GitHub upload note
Upload source code only. Do not commit large audio/media files or generated build folders.
Add a `.gitignore` before pushing.
