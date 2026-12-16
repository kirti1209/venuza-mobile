# Venuza build environments

Venuza has three compile-time environments: `dev`, `staging`, and `prod`.

| Environment | Android flavor | Apple scheme | Entry point | Application / bundle ID | Display name |
| --- | --- | --- | --- | --- | --- |
| Development | `dev` | `Dev` | `lib/main_dev.dart` | `com.venuza.app.dev` | Venuza Dev |
| Staging | `staging` | `Staging` | `lib/main_staging.dart` | `com.venuza.app.staging` | Venuza Stage |
| Production | `prod` | `Production` | `lib/main_prod.dart` | `com.venuza.app` | Venuza |

The three identities can be installed together because each flavor uses a distinct application ID / bundle identifier.

## Environment selection

Each flavor entry point initializes the matching environment and then reuses the shared `bootstrap()` startup path.

`--dart-define=APP_ENV=<dev|staging|prod>` remains available for the default `lib/main.dart` entry point. Flavor builds should still pass the matching entry point so the environment cannot drift from the native flavor.

| Environment | `APP_ENV` | Network logging | Placeholder API base URL |
| --- | --- | --- | --- |
| Development | `dev` | Enabled | `https://api-dev.venuza.example` |
| Staging | `staging` | Disabled | `https://api-staging.venuza.example` |
| Production | `prod` | Disabled | `https://api.venuza.example` |

These API URLs are placeholders. Replace them in `lib/core/config/env_config.dart` before connecting to a real backend. Production must keep development logging disabled.

## Run

Android:

```bash
flutter run --flavor dev -t lib/main_dev.dart --dart-define=APP_ENV=dev
flutter run --flavor staging -t lib/main_staging.dart --dart-define=APP_ENV=staging
flutter run --flavor prod -t lib/main_prod.dart --dart-define=APP_ENV=prod
```

iOS and macOS use the Xcode scheme names. Flutter maps `--flavor dev` to scheme `Dev` and `--flavor staging` to scheme `Staging`. Production uses `--flavor Production` because the scheme is named `Production`.

```bash
flutter run --flavor Dev -t lib/main_dev.dart --dart-define=APP_ENV=dev
flutter run --flavor Staging -t lib/main_staging.dart --dart-define=APP_ENV=staging
flutter run --flavor Production -t lib/main_prod.dart --dart-define=APP_ENV=prod
```

After custom Apple schemes exist, Flutter requires `--flavor` for iOS and macOS builds.

## Android APKs

```bash
flutter build apk --debug --flavor dev -t lib/main_dev.dart --dart-define=APP_ENV=dev
flutter build apk --debug --flavor staging -t lib/main_staging.dart --dart-define=APP_ENV=staging
flutter build apk --debug --flavor prod -t lib/main_prod.dart --dart-define=APP_ENV=prod
```

Release APKs use the same flavor and target flags with `--release` after a production signing config is added.

## iOS

```bash
flutter build ios --debug --simulator --flavor Dev -t lib/main_dev.dart --dart-define=APP_ENV=dev
flutter build ios --debug --simulator --flavor Staging -t lib/main_staging.dart --dart-define=APP_ENV=staging
flutter build ios --debug --simulator --flavor Production -t lib/main_prod.dart --dart-define=APP_ENV=prod
```

Device and archive builds use the same schemes. Confirm the Apple Developer team, provisioning profiles, and bundle IDs for `com.venuza.app.dev`, `com.venuza.app.staging`, and `com.venuza.app` before release.

## macOS

```bash
flutter build macos --debug --flavor Dev -t lib/main_dev.dart --dart-define=APP_ENV=dev
flutter build macos --debug --flavor Staging -t lib/main_staging.dart --dart-define=APP_ENV=staging
flutter build macos --debug --flavor Production -t lib/main_prod.dart --dart-define=APP_ENV=prod
```

macOS builds keep deployment target `12.0`. Project-level xcconfigs supply Flutter and warning settings. Runner target xcconfigs supply AppInfo metadata and include the matching CocoaPods xcconfig once.

## Values to replace before production release

- Placeholder API base URLs in `lib/core/config/env_config.dart`
- Android release signing, which currently uses the debug signing config
- iOS / macOS signing teams, certificates, and provisioning profiles for each bundle ID
- Any store listing, privacy, and backend configuration that still points at placeholder hosts
