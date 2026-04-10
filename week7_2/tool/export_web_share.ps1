$ErrorActionPreference = "Stop"

$projectRoot = Split-Path -Parent $PSScriptRoot
$outputDir = Join-Path $projectRoot "_web_share"

if (Test-Path $outputDir) {
  Remove-Item -LiteralPath $outputDir -Recurse -Force
}

New-Item -ItemType Directory -Path $outputDir | Out-Null

$itemsToCopy = @(
  "assets",
  "lib",
  "test",
  "web",
  ".gitignore",
  ".metadata",
  "analysis_options.yaml",
  "pubspec.lock",
  "pubspec.yaml",
  "README.md",
  "run_chrome.bat",
  "run_edge.bat"
)

foreach ($item in $itemsToCopy) {
  $source = Join-Path $projectRoot $item
  if (Test-Path $source) {
    Copy-Item -LiteralPath $source -Destination $outputDir -Recurse -Force
  }
}

Write-Host "Created web-only share at: $outputDir"
