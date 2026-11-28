$ErrorActionPreference = 'Stop'

$SourceDir = Split-Path -Parent $PSScriptRoot
$TargetDir = Join-Path $env:USERPROFILE '.gemini\config\plugins\agy-codex-sync'

Write-Host "Installing agy-codex-sync from $SourceDir -> $TargetDir"
if (Test-Path $TargetDir) {
  Remove-Item -Path $TargetDir -Recurse -Force
}
New-Item -ItemType Directory -Path $TargetDir -Force | Out-Null

foreach ($item in @('plugin.json', 'logo.svg', 'README.md', 'sidecars', 'skills')) {
  $src = Join-Path $SourceDir $item
  if (Test-Path $src) {
    Copy-Item -Path $src -Destination (Join-Path $TargetDir $item) -Recurse -Force
  }
}

Write-Host "Installed successfully to: $TargetDir"
Write-Host "Restart or reload Antigravity plugins if the sidecar panel does not appear immediately."
