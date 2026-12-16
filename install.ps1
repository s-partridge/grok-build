$ErrorActionPreference = 'Stop'

$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$src = Join-Path $root 'target\release\xai-grok-pager.exe'
$destDir = Join-Path $env:USERPROFILE '.grok\bin'
$dest = Join-Path $destDir 'grok.exe'

if (-not (Test-Path -LiteralPath $src)) {
    Write-Error "Missing $src. Build it with: cargo build -p xai-grok-pager-bin --release"
}

New-Item -ItemType Directory -Force -Path $destDir | Out-Null
Copy-Item -LiteralPath $src -Destination $dest -Force
Write-Output "Installed $dest"
