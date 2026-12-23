#requires -Version 5.1
<#
.SYNOPSIS
  Install, update or remove ZenRing Arena Mode for your AI agent.
.DESCRIPTION
  Writes an idempotent ZenRing block into the instruction file of your AI agent and
  copies the protocol next to it. Safe to re-run: an existing block is replaced,
  never duplicated.
.EXAMPLE
  .\zenring.ps1
.EXAMPLE
  .\zenring.ps1 -Platform cursor -DryRun
.EXAMPLE
  .\zenring.ps1 -Platform all -Scope global
.EXAMPLE
  .\zenring.ps1 -Uninstall
.EXAMPLE
  .\zenring.ps1 -Doctor
#>
[CmdletBinding()]
param(
    [ValidateSet('auto', 'opencode', 'claude', 'gemini', 'chatgpt', 'grok', 'copilot',
        'cursor', 'windsurf', 'cline', 'aider', 'continue', 'zed', 'all')]
    [string]$Platform = 'auto',

    [ValidateSet('project', 'global')]
    [string]$Scope = 'project',

    [string]$Target = '',

    [switch]$DryRun,
    [switch]$Uninstall,
    [switch]$Doctor
)

$ErrorActionPreference = 'Stop'

$RepoRoot = Split-Path -Parent $PSScriptRoot
$Version = (Get-Content (Join-Path $RepoRoot 'VERSION') -Raw).Trim()
$Root = if ($Target) { (Resolve-Path $Target).Path } else { (Get-Location).Path }

$defs = @{
    opencode = @{ Label = 'OpenCode'; ProjectFile = 'AGENTS.md'; Header = ''
        GlobalFile = (Join-Path $HOME '.config\opencode\AGENTS.md')
        GlobalDir = (Join-Path $HOME '.config\opencode') }
    claude = @{ Label = 'Claude Code'; ProjectFile = 'CLAUDE.md'; Header = ''
        GlobalFile = (Join-Path $HOME '.claude\CLAUDE.md')
        GlobalDir = (Join-Path $HOME '.claude') }
    gemini = @{ Label = 'Gemini CLI'; ProjectFile = 'GEMINI.md'; Header = ''
        GlobalFile = (Join-Path $HOME '.gemini\GEMINI.md')
        GlobalDir = (Join-Path $HOME '.gemini') }
    copilot = @{ Label = 'GitHub Copilot'; ProjectFile = '.github/copilot-instructions.md'; Header = ''
        GlobalFile = $null; GlobalDir = $null }
    cursor = @{ Label = 'Cursor'; ProjectFile = '.cursor/rules/zenring.mdc'
        Header = "---`ndescription: ZenRing Arena Mode`nglobs:`nalwaysApply: true`n---`n"
        GlobalFile = (Join-Path $HOME '.cursor\rules\zenring.mdc')
        GlobalDir = (Join-Path $HOME '.cursor\rules') }
    windsurf = @{ Label = 'Windsurf'; ProjectFile = '.windsurf/rules/zenring.md'
        Header = "---`ntrigger: model_decision`ndescription: ZenRing Arena Mode`n---`n"
        GlobalFile = $null; GlobalDir = $null }
    cline = @{ Label = 'Cline'; ProjectFile = '.clinerules/zenring.md'; Header = ''
        GlobalFile = $null; GlobalDir = $null }
    aider = @{ Label = 'Aider'; ProjectFile = 'CONVENTIONS.md'; Header = ''
        GlobalFile = $null; GlobalDir = $null }
    'continue' = @{ Label = 'Continue'; ProjectFile = '.continue/rules/zenring.md'
        Header = "---`ndescription: ZenRing Arena Mode`nalwaysApply: true`n---`n"
        GlobalFile = $null; GlobalDir = $null }
    zed = @{ Label = 'Zed'; ProjectFile = '.rules'; Header = ''
        GlobalFile = $null; GlobalDir = $null }
    chatgpt = @{ Label = 'ChatGPT'; ProjectFile = $null; Header = ''
        GlobalFile = $null; GlobalDir = $null }
    grok = @{ Label = 'Grok'; ProjectFile = $null; Header = ''
        GlobalFile = $null; GlobalDir = $null }
}

function Get-Block {
    param([string]$ProtocolPath)
    $template = @'
<!-- zenring:start v{0} -->
## ZenRing / Arena Mode

Trigger: the user asks to enter, use or launch ZenRing or Arena Mode ("use zenring", "enter arena mode"). The token `-=-=-=` also works.

Read the protocol at `{1}` and follow it as the head constitution while Arena Mode is active. Print its activation announcement once, then continue with the task.

End only with `-+`.

Shortcuts: `/*` build | `-+` end | `q<N>` agents | `123123123` death battle | `qweqweqwe` end round | `commands` list
<!-- zenring:end -->
'@
    return $template -f $Version, $ProtocolPath
}

function Set-ZenRingBlock {
    param(
        [string]$Path,
        [string]$Header = '',
        [string]$Block = '',
        [switch]$Remove
    )

    $exists = Test-Path $Path
    $abs = if ($exists) { (Resolve-Path $Path).Path } else { $Path }
    $content = if ($exists) { [IO.File]::ReadAllText($abs) } else { '' }
    $pattern = '(?s)<!-- zenring:start.*?<!-- zenring:end -->'

    if ($Remove) {
        if (-not $exists -or $content -notmatch $pattern) {
            Write-Host "  skip (nothing to remove): $Path"
            return
        }
        $new = [regex]::Replace($content, $pattern, '').TrimEnd()
        $onlyFrontmatter = $new -match '(?s)^---\s*.*?\s*---$'
        if ([string]::IsNullOrWhiteSpace($new) -or $onlyFrontmatter) {
            if ($DryRun) { Write-Host "  [dry-run] would delete file: $Path" }
            else { Remove-Item $abs; Write-Host "  removed file: $Path" }
        }
        else {
            if ($DryRun) { Write-Host "  [dry-run] would remove block from: $Path" }
            else { [IO.File]::WriteAllText($abs, $new + "`n"); Write-Host "  removed block: $Path" }
        }
        return
    }

    if ($content -match $pattern) {
        $new = [regex]::Replace($content, $pattern, $Block)
        $action = 'updated'
    }
    else {
        $trimmed = $content.TrimEnd()
        $new = if ($trimmed) { $trimmed + "`n`n" + $Block + "`n" } else { $Header + $Block + "`n" }
        $action = 'installed'
    }

    if ($DryRun) {
        Write-Host "  [dry-run] would be $action`: $Path"
        return
    }
    $dir = Split-Path -Parent $abs
    if ($dir -and -not (Test-Path $dir)) { New-Item -ItemType Directory -Force -Path $dir | Out-Null }
    [IO.File]::WriteAllText($abs, $new)
    Write-Host "  $action`: $Path"
}

function Install-Protocol {
    param([string]$Dir, [string]$MainName)
    if ($DryRun) {
        Write-Host "  [dry-run] would copy protocol to $Dir\$MainName"
        return
    }
    New-Item -ItemType Directory -Force -Path $Dir | Out-Null
    Copy-Item (Join-Path $RepoRoot 'core\arena.md') (Join-Path $Dir $MainName) -Force
    Copy-Item (Join-Path $RepoRoot 'core\arena-lite.md') (Join-Path $Dir 'arena-lite.md') -Force
}

Write-Host "ZenRing $Version  ($Scope scope, $Root)"

# --- choose platforms -------------------------------------------------------
if ($Platform -eq 'all') {
    $selected = @($defs.Keys | Where-Object { $defs[$_].ProjectFile } | Sort-Object)
}
elseif ($Platform -ne 'auto') {
    $selected = @($Platform)
}
else {
    $selected = @()
    foreach ($p in ($defs.Keys | Sort-Object)) {
        $f = $defs[$p].ProjectFile
        if (-not $f) { continue }
        $first = ($f -split '[\\/]')[0]
        $probe = Join-Path $Root $first
        if (Test-Path $probe) { $selected += $p }
    }
    $selected = @($selected | Sort-Object -Unique)
    if (-not $selected) {
        Write-Host ''
        Write-Host 'No AI agent config detected. Pick a platform:'
        $names = @($defs.Keys | Where-Object { $defs[$_].ProjectFile } | Sort-Object)
        for ($i = 0; $i -lt $names.Count; $i++) {
            Write-Host ("  [{0}] {1}" -f ($i + 1), $names[$i])
        }
        $answer = Read-Host 'Number (or Enter to cancel)'
        if ($answer -match '^\d+$' -and [int]$answer -ge 1 -and [int]$answer -le $names.Count) {
            $selected = @($names[[int]$answer - 1])
        }
        else { Write-Host 'Nothing to do.'; exit 0 }
    }
}

# --- act --------------------------------------------------------------------
foreach ($p in $selected) {
    $def = $defs[$p]
    Write-Host ''
    Write-Host "[$($def.Label)]"

    if (-not $def.ProjectFile) {
        Write-Host "  No config file on this platform. Paste core/arena-lite.md into the chat, then say 'use zenring'."
        continue
    }

    $effScope = $Scope
    if ($effScope -eq 'global' -and -not $def.GlobalFile) {
        Write-Host "  No known global config for $($def.Label); using project scope."
        $effScope = 'project'
    }

    if ($effScope -eq 'global') {
        $file = $def.GlobalFile
        $protocolDir = $def.GlobalDir
        $protocolName = 'arena-mode-protocol.md'
        $protocolRef = Join-Path $protocolDir $protocolName
    }
    else {
        $file = Join-Path $Root $def.ProjectFile
        $protocolDir = Join-Path $Root '.zenring'
        $protocolName = 'arena.md'
        $protocolRef = '.zenring/arena.md'
    }

    if ($Doctor) {
        if (Test-Path $file) {
            $c = [IO.File]::ReadAllText((Resolve-Path $file).Path)
            if ($c -match '<!-- zenring:start v([^ ]+) -->') {
                Write-Host "  OK: block v$($Matches[1]) in $file"
            }
            else { Write-Host "  MISSING: no ZenRing block in $file" }
        }
        else { Write-Host "  not installed: $file" }
        continue
    }

    if ($Uninstall) {
        Set-ZenRingBlock -Path $file -Remove
        continue
    }

    Install-Protocol -Dir $protocolDir -MainName $protocolName
    Set-ZenRingBlock -Path $file -Header $def.Header -Block (Get-Block $protocolRef)
}

if ($DryRun -and -not $Uninstall -and -not $Doctor) {
    Write-Host ''
    Write-Host 'Block that would be written (project scope example):'
    Write-Host (Get-Block '.zenring/arena.md')
}
if ($Uninstall) {
    Write-Host ''
    Write-Host 'Note: copied protocol files (.zenring/ or the global config dir) were left in place.'
}
