# week7_2

Responsive Flutter landing page.

## Run on Web

Use one of these commands to force a web device:

```powershell
flutter pub get
flutter run -d chrome
```

```powershell
flutter pub get
flutter run -d edge
```

You can also use:

- `run_chrome.bat`
- `run_edge.bat`

## Share With Another Machine

Do not send generated local folders such as:

- `.dart_tool/`
- `build/`
- `.idea/`

If the other machine only needs Chrome or Edge, create a web-only share:

```powershell
powershell -ExecutionPolicy Bypass -File .\tool\export_web_share.ps1
```

This creates `_web_share/` with only the files needed for web. Send that
folder instead of the full project folder.

## Why This Helps

Windows `Developer Mode` is tied to Flutter desktop workflows. A clean web-only
copy avoids accidental Windows desktop runs and keeps machine-specific files out
of the shared project.
