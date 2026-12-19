# Copies the Obsidian vault into ./content (read-only publishing copy), then regenerates the landing page.
param([string]$Vault = "C:\Users\lienc\OneDrive\Desktop\Monster Hunter combat D&D")
$dest = Join-Path $PSScriptRoot "content"
robocopy $Vault $dest /MIR /XD ".obsidian" ".claude" ".git" /XF "Untitled*" "index.md" /NFL /NDL /NJH /NJS | Out-Null
if ($LASTEXITCODE -ge 8) { throw "robocopy failed ($LASTEXITCODE)" }
@'
---
title: Monster Hunter D&D
---

Welcome! This is a homebrew D&D combat system inspired by Monster Hunter (Iceborne / Sunbreak).

- Start with the [[Player|Player's Handbook]] - everything you need to play a hunter.
- Browse the folders in the sidebar for weapon classes, the Smithy, items, and combat rules.
- Use the comment box at the bottom of any page to leave feedback (GitHub login required).

This site is read-only - the rules are edited by the DM.
'@ | Set-Content -Path (Join-Path $dest "index.md") -Encoding utf8
Write-Host "Synced vault -> $dest"
