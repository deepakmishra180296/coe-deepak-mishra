# Wonderous smoke test

A basic smoke test for the Wonderous app. The test lives in this repo. The app lives in my fork: [deepakmishra180296/flutter-wonderous-app](https://github.com/deepakmishra180296/flutter-wonderous-app).

## What it checks

- **Wonders data:** all eight wonders load, and each has its own type and a title.
- **String helpers:** a few of the app's text helpers return the expected results.
- **App start:** the real app (`WondersApp`) builds its first frame without an exception.

## Setup

1. Clone the fork and this repo side by side in the same parent folder:

   ```
   mobile-testing/
     flutter-wonderous-app/    # the fork
     coe-deepak-mishra/        # this repo
   ```

2. The fork needs `flutter_test` under `dev_dependencies` in its `pubspec.yaml`:

   ```yaml
   dev_dependencies:
     flutter_test:
       sdk: flutter
   ```

## Run it

Run it from the root of the fork, not from this folder:

```
cd flutter-wonderous-app
flutter pub get
flutter test ../coe-deepak-mishra/code/wonderous-smoke-test/smoke_test.dart
```

A pass ends with `All tests passed!`. A saved run is in [part-1/assets/flutter-test-output.txt](../../part-1/assets/flutter-test-output.txt).

## Why it runs from the fork

`flutter test` has to run inside a Flutter project. The test imports the app as `package:wonders/...`, so it needs the fork's packages and assets. Running from the fork's root gives it both. The test file can stay in this repo.

## Known limits

- It is a smoke test. It doesn't tap through any screens.
- VS Code shows red errors in `smoke_test.dart` because the file sits outside the fork's package. The command line run is not affected.
- The fork has to be next to this repo, or the path in the command has to change.
