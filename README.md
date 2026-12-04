# Spelling Bee - Flutter mobile game starter

This is a Flutter app project for Android and iOS. Local pass-and-play gameplay is implemented. The online screen is a placeholder until a secure multiplayer backend is connected.

## Build an Android APK without installing Flutter on your phone

This repository includes a GitHub Actions workflow at `.github/workflows/build-android.yml`.

1. Create a GitHub repository.
2. Upload the contents of this project to the repository (the `.github` folder must be included).
3. Open the repository's **Actions** tab.
4. Select **Build Android APK** and press **Run workflow**, or push to the `main` branch.
5. When the workflow finishes, open the run and download the `spelling-bee-android-apk` artifact.
6. Extract the downloaded artifact ZIP to get `app-release.apk`, then install it on your Android phone.

The APK is built on a GitHub-hosted Linux x64 runner, not on the phone's ARM64 Debian container.

## Local build (if you later use a supported computer)

Install Flutter and Android SDK, then run:
```bash
flutter pub get
flutter create --platforms=android,ios --org com.spellingbee .
flutter build apk --release
```

iOS builds require macOS and Xcode.

## Online multiplayer

Online multiplayer is not active yet. It needs a Supabase project and secure server-side game logic. Do not place a Supabase service-role key in the mobile app.
