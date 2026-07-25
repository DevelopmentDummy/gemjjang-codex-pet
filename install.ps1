# 젬짱 Codex Pet 설치 (Windows)
$ErrorActionPreference = "Stop"

$codexHome = if ($env:CODEX_HOME) { $env:CODEX_HOME } else { Join-Path $env:USERPROFILE ".codex" }
$dest = Join-Path $codexHome "pets\gemjjang"
$src  = Join-Path $PSScriptRoot "pets\gemjjang"

New-Item -ItemType Directory -Force -Path $dest | Out-Null
Copy-Item (Join-Path $src "pet.json") $dest -Force
Copy-Item (Join-Path $src "spritesheet.webp") $dest -Force

Write-Host "[OK] 설치 완료: $dest"
Write-Host "Codex 데스크톱 -> Settings -> Appearance -> Pets -> 젬짱 선택 -> /pet 으로 소환"
