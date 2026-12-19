# Copies the Obsidian vault into ./content (read-only publishing copy), then regenerates the landing page.
param([string]$Vault = "C:\Users\lienc\OneDrive\Desktop\Monster Hunter combat D&D")
$dest = Join-Path $PSScriptRoot "content"
robocopy $Vault $dest /MIR /XD ".obsidian" ".claude" ".git" /XF "Untitled*" "index.md" "Monster-Hunter-DnD-vault.zip" /NFL /NDL /NJH /NJS | Out-Null
if ($LASTEXITCODE -ge 8) { throw "robocopy failed ($LASTEXITCODE)" }
@'
---
title: Monster Hunter D&D
---

Welcome! This is a homebrew D&D combat system inspired by Monster Hunter (Iceborne / Sunbreak).

- Start with the [[Player|Player's Handbook]] - everything you need to play a hunter.
- Browse the folders in the sidebar for weapon classes, the Smithy, items, and combat rules.
- [Download the whole vault as a .zip](Monster-Hunter-DnD-vault.zip) - unzip it and open the folder in Obsidian (Open folder as vault).
- Use the comment box at the bottom of any page to leave feedback (GitHub login required).

This site is read-only - the rules are edited by the DM.
'@ | Set-Content -Path (Join-Path $dest "index.md") -Encoding utf8
# Build a downloadable copy of the vault
$stage = Join-Path $env:TEMP "mh-vault-stage"
$folder = Join-Path $stage "Monster-Hunter-DnD"
if (Test-Path $stage) { Remove-Item $stage -Recurse -Force }
robocopy $dest $folder /E /XF "index.md" "Monster-Hunter-DnD-vault.zip" /NFL /NDL /NJH /NJS | Out-Null
if ($LASTEXITCODE -ge 8) { throw "robocopy (zip staging) failed ($LASTEXITCODE)" }
$zip = Join-Path $dest "Monster-Hunter-DnD-vault.zip"
if (Test-Path $zip) { Remove-Item $zip -Force }
& "$env:SystemRoot\System32\tar.exe" -a -c -f $zip -C $stage "Monster-Hunter-DnD"
if ($LASTEXITCODE -ne 0 -or -not (Test-Path $zip)) { throw "zip creation failed" }
Remove-Item $stage -Recurse -Force
Write-Host "Synced vault -> $dest"
