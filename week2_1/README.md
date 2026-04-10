# music_app

Flutter UI demo for a music app.

## Run on a new machine

Requirements:

- Flutter stable is installed
- `flutter` is available in `PATH`
- If using VS Code, install the Dart and Flutter extensions

Steps:

```bash
flutter pub get
flutter run
```

To run on web:

```bash
flutter run -d chrome
```

For VS Code Start Debugging:

- Use `Flutter Web (Chrome)` or `Flutter Web (Edge)` from Run and Debug
- Do not use the default device if it points to Windows desktop

## Portability notes

- Do not commit or share local files such as `.idea/`, `*.iml`, `build/`, or `.dart_tool/`
- This project intentionally keeps shared `.vscode/launch.json` so the Start button targets Chrome or Edge
- Do not commit `android/local.properties` because it contains machine-specific SDK paths
- Remove `pubspec.lock` before sharing a zip so the target machine can resolve package versions compatible with its own Flutter SDK
- Before sending the project as a zip, run `powershell -ExecutionPolicy Bypass -File .\prepare_for_share.ps1`
- If an IDE already opened this project with an old local setup, close the project and reopen it so Flutter or Android Studio can regenerate the local config
