# Installs the shared skills and global guidance for Codex, Claude Code,
# Antigravity, and GitHub Copilot on Windows, where symlinks need admin rights
# or Developer Mode. Copies instead of linking; re-run after changes. Unchanged
# targets are left alone.
#
#   powershell -ExecutionPolicy Bypass -File .\install.ps1
#
# Optional machine-local guidance lives at ~/.agents/local.md outside this
# repository and is appended when present.
#
# Pulls the repository first when run from a git clone. Retires only unchanged
# copies recorded by an earlier install in that skill directory.

$ErrorActionPreference = 'Stop'
$repo = $PSScriptRoot

if ((Test-Path (Join-Path $repo '.git')) -and (Get-Command git -ErrorAction SilentlyContinue)) {
    git -C $repo pull --ff-only
    if ($LASTEXITCODE -ne 0) { Write-Warning 'git pull failed; installing the current checkout.' }
}

function Get-TreeFingerprint($dir) {
    if (-not (Test-Path -LiteralPath $dir)) { return '' }
    $root = (Resolve-Path -LiteralPath $dir).Path
    (Get-ChildItem -LiteralPath $root -Force -Recurse | Sort-Object FullName | ForEach-Object {
        $relative = $_.FullName.Substring($root.Length)
        if ($_.Attributes -band [IO.FileAttributes]::ReparsePoint) {
            throw "Unexpected link in skill: $($_.FullName)"
        } elseif ($_.PSIsContainer) {
            $relative + '/'
        } else {
            $relative + ':' + (Get-FileHash -LiteralPath $_.FullName -Algorithm SHA256).Hash
        }
    }) -join "`n"
}

function Sync-Dir($source, $target, $fingerprint, $saved) {
    if (Test-Path -LiteralPath $target) {
        if ((Get-Item -LiteralPath $target -Force).Attributes -band [IO.FileAttributes]::ReparsePoint) {
            throw "Refusing to replace linked skill: $target"
        }
        $actual = Get-TreeFingerprint $target
        if ($actual -ceq $fingerprint) {
            Write-Host "  unchanged  $target"
            return
        }
        if ($saved -and $actual -ceq $saved.Value) {
            Remove-Item -LiteralPath $target -Recurse -Force
        } else {
            # Includes copies from before we tracked ownership. Keep them outside skill discovery.
            $backups = Join-Path (Split-Path (Split-Path $target)) 'agent-skills-backups'
            New-Item -ItemType Directory -Path $backups -Force | Out-Null
            $backup = Join-Path $backups "$(Split-Path $target -Leaf)-$([guid]::NewGuid())"
            Move-Item -LiteralPath $target -Destination $backup
            Write-Warning "Saved previous copy of $target in $backup"
        }
    } else {
        New-Item -ItemType Directory -Path (Split-Path $target) -Force | Out-Null
    }
    Copy-Item -LiteralPath $source -Destination $target -Recurse -Force
    Write-Host "  updated    $target"
}

function Sync-Text($text, $target) {
    if ((Test-Path $target) -and [IO.File]::ReadAllText($target) -ceq $text) {
        Write-Host "  unchanged  $target"
        return
    }
    New-Item -ItemType Directory -Path (Split-Path $target) -Force | Out-Null
    [IO.File]::WriteAllText($target, $text)
    Write-Host "  updated    $target"
}

# Codex and Copilot read ~/.agents/skills; Claude Code reads ~/.claude/skills;
# Antigravity reads ~/.gemini/config/skills.
Write-Host 'Skills'
$skills = @(Get-ChildItem -LiteralPath (Join-Path $repo 'skills') -Directory)
if (!$skills.Count) { throw 'No source skills found.' }
$current = [ordered]@{}
foreach ($skill in $skills) {
    $current[$skill.Name] = Get-TreeFingerprint $skill.FullName
}
foreach ($relative in '.agents\skills', '.claude\skills', '.gemini\config\skills') {
    $root = Join-Path $HOME $relative
    $manifest = Join-Path $root '.agent-skills.json'
    $previous = [pscustomobject]@{}
    if (Test-Path -LiteralPath $manifest) {
        $previous = [IO.File]::ReadAllText($manifest) | ConvertFrom-Json
    }
    foreach ($skill in $skills) {
        $saved = $previous.PSObject.Properties[$skill.Name]
        Sync-Dir $skill.FullName (Join-Path $root $skill.Name) $current[$skill.Name] $saved
    }
    # Enumerate actual children. Never construct a deletion path from the manifest.
    foreach ($dir in Get-ChildItem -LiteralPath $root -Directory) {
        if ($current.Contains($dir.Name)) { continue }
        $saved = $previous.PSObject.Properties[$dir.Name]
        if (!$saved) { continue }
        if (($dir.Attributes -band [IO.FileAttributes]::ReparsePoint) -or
            $saved.Value -cne (Get-TreeFingerprint $dir.FullName)) {
            Write-Warning "Keeping locally changed retired skill: $($dir.FullName)"
            continue
        }
        Remove-Item -LiteralPath $dir.FullName -Recurse -Force
        Write-Host "  removed  $($dir.FullName)"
    }
    Sync-Text (ConvertTo-Json -InputObject $current) $manifest
}

# One guidance file, copied to each harness's user-level instructions.
# Overwrites ~/.claude/CLAUDE.md; put machine-local notes in ~/.agents/local.md.
Write-Host 'Guidance'
$guidance = [IO.File]::ReadAllText((Join-Path $repo 'context\AGENTS.md')).TrimEnd()
$localMd = Join-Path $HOME '.agents\local.md'
if (Test-Path $localMd) {
    $localText = [IO.File]::ReadAllText($localMd).Trim()
    if ($localText) {
        $guidance = $guidance + "`n`n" + $localText
    }
}
$guidance = $guidance + "`n"
foreach ($target in '.codex\AGENTS.md', '.claude\CLAUDE.md', '.copilot\copilot-instructions.md', '.gemini\AGENTS.md') {
    Sync-Text $guidance (Join-Path $HOME $target)
}

# Both harnesses write their config files themselves, so merge the shared keys
# in rather than copying; keys the harness adds stay. Needs Python 3.11+.
Write-Host 'Harness settings'
$python = Get-Command python3, python -ErrorAction SilentlyContinue | Select-Object -First 1
if (-not $python) {
    Write-Warning 'Python not found; shared Claude Code and Codex settings were not merged.'
} else {
    $merge = Join-Path $repo 'scripts\merge-config.py'
    & $python.Source $merge (Join-Path $repo 'context\claude-settings.json') (Join-Path $HOME '.claude\settings.json')
    & $python.Source $merge (Join-Path $repo 'context\codex-config.toml') (Join-Path $HOME '.codex\config.toml')
}
