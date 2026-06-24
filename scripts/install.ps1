param(
  [string]$PetDir = "$HOME\.codex\pets\gugu-gaga"
)

$ErrorActionPreference = "Stop"
$repoRoot = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)

New-Item -ItemType Directory -Force -Path $PetDir | Out-Null
Copy-Item -LiteralPath (Join-Path $repoRoot "pet.json") -Destination (Join-Path $PetDir "pet.json") -Force
Copy-Item -LiteralPath (Join-Path $repoRoot "spritesheet.webp") -Destination (Join-Path $PetDir "spritesheet.webp") -Force

Write-Host "Installed gugu-gaga to $PetDir"
Write-Host "Restart or refresh Codex to load the pet."
