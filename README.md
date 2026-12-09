# Finance Manager

A Flutter app (Android, iOS and web) for managing personal finances. Currently it has a single email and password login page. The backend (Laravel API) is not connected yet.

## Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) 3.50 or newer (includes Dart 3.14)
- Google Chrome, to run the app in the browser
- Optional, for mobile:
  - **iOS:** Xcode and CocoaPods (macOS only)
  - **Android:** Android Studio with an SDK and an emulator

On macOS, install Flutter with Homebrew:

```bash
brew install --cask flutter
```

Then run `flutter doctor` and fix anything it flags for the platforms you want to use.

## Run locally

1. Clone the repo and go into it:

   ```bash
   git clone <repo-url>
   cd finance-manager
   ```

2. Install dependencies:

   ```bash
   flutter pub get
   ```

3. Run the app on a platform of your choice.

   **Chrome (quickest):**

   ```bash
   flutter run -d chrome
   ```

   **Without opening a browser window**, served at <http://localhost:8080>:

   ```bash
   flutter run -d web-server --web-port 8080
   ```

   **iOS Simulator** (requires Xcode and CocoaPods):

   ```bash
   open -a Simulator
   flutter run
   ```

   **Android emulator** (requires Android Studio): start an emulator from Device Manager, then:

   ```bash
   flutter run
   ```

   Run `flutter devices` to list available targets, and `flutter run -d <device-id>` to pick one.

While the app is running in the terminal, press `r` for hot reload, `R` for a full restart, and `q` to quit.

## Checks

```bash
flutter analyze
flutter test
```

## Project structure

```
lib/
  main.dart                          App entry point
  app.dart                           MaterialApp, theme
  features/
    auth/presentation/login_page.dart  Login screen
test/                                Widget tests
```

## Notes

- Flutter 3.50 moved Material widgets into a separate package, so import `package:material_ui/material_ui.dart` instead of `package:flutter/material.dart`.
- Login is a placeholder. Submitting shows a message until the Laravel auth API is available.
- The Android and iOS bundle ID is still the default `com.example.financeManager`. Change it before publishing.
