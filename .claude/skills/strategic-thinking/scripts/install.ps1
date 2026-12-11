# Windows installer for the strategic-thinking skill (Claude Code + Codex).
# Safe to re-run: replaces only its own skill folder and its own marked block.
$ErrorActionPreference = "Stop"
$Src   = Split-Path -Parent $PSScriptRoot
$Name  = "strategic-thinking"
$Block = Get-Content -Raw (Join-Path $Src "references\global-trigger.md")

function Install-Skill($dir) {
  New-Item -ItemType Directory -Force -Path $dir | Out-Null
  $dest = Join-Path $dir $Name
  if (Test-Path $dest) {  # back up OUTSIDE the skills dir so it never loads as a duplicate
    $bk = Join-Path (Split-Path $dir) "skill-backups"; New-Item -ItemType Directory -Force -Path $bk | Out-Null
    Move-Item $dest (Join-Path $bk "$Name.$([DateTimeOffset]::Now.ToUnixTimeSeconds())")
  }
  Copy-Item -Recurse $Src $dest
  Write-Host "skill -> $dest"
}
function Add-Trigger($file) {
  New-Item -ItemType Directory -Force -Path (Split-Path $file) | Out-Null
  $text = if (Test-Path $file) { Get-Content -Raw $file } else { "" }
  $text = [regex]::Replace($text, '(?s)\r?\n?<!-- strategic-thinking:start -->.*?<!-- strategic-thinking:end -->\r?\n?', '')
  if ($text.Length -gt 0) { $text = $text.TrimEnd() + "`n`n" }
  Set-Content -Path $file -Value ($text + $Block) -NoNewline
  Write-Host "trigger -> $file"
}
Install-Skill "$HOME\.claude\skills"
Install-Skill "$HOME\.codex\skills"
Install-Skill "$HOME\.agents\skills"
Add-Trigger "$HOME\.claude\CLAUDE.md"
Add-Trigger "$HOME\.codex\AGENTS.md"
Write-Host "Done. Restart Claude Code / Codex to load the skill."
