$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$projectRoot = Split-Path -Parent $scriptDir

$generatedPaths = @(
  ".dart_tool",
  ".idea",
  "build",
  ".flutter-plugins-dependencies",
  "android/local.properties",
  "ios/Flutter/ephemeral",
  "ios/Flutter/Generated.xcconfig",
  "ios/Flutter/flutter_export_environment.sh",
  "macos/Flutter/ephemeral",
  "linux/flutter/ephemeral",
  "windows/flutter/ephemeral"
)

foreach ($relativePath in $generatedPaths) {
  $absolutePath = Join-Path $projectRoot $relativePath
  if (Test-Path -LiteralPath $absolutePath) {
    Remove-Item -LiteralPath $absolutePath -Recurse -Force
    Write-Host "Removed $relativePath"
  }
}

Write-Host ""
Write-Host "Project local state was cleaned."
Write-Host "On the target machine, run:"
Write-Host "  flutter pub get"
Write-Host "  flutter run"
