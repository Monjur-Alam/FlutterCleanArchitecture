# Flutter Clean App (Runnable Skeleton)

This is a runnable Flutter skeleton focused on **Clean Architecture** folder structure.

## How to run

1. Extract the zip and open terminal in the project folder.
2. Get packages:
   ```
   flutter pub get
   ```
3. Run on Chrome:
   ```
   flutter run -d chrome
   ```
   or build for web:
   ```
   flutter build web
   ```

## To add mobile platforms (iOS/Android)
If you need iOS/Android folders, run:
```
flutter create .
```
This will generate the platform-specific folders while preserving the existing `lib/` and `pubspec.yaml`.

