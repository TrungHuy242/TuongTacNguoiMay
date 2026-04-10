@echo off
flutter pub get
if errorlevel 1 exit /b %errorlevel%
flutter run -d chrome
