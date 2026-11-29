# Compatible with Windows PowerShell 5.1 and PowerShell 7.
[CmdletBinding()]
param()
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
Push-Location -LiteralPath $root
try {
    $top = git rev-parse --show-toplevel
    if ($LASTEXITCODE -ne 0 -or (Resolve-Path -LiteralPath $top).Path -ne (Resolve-Path -LiteralPath $root).Path) {
        throw 'Run this script from an actual clone of the repository.'
    }
    $status = @(git status --porcelain --untracked-files=all)
    if ($LASTEXITCODE -ne 0 -or $status.Count -ne 0) {
        throw 'The working tree must be clean. Review git status and commit or otherwise preserve your work first.'
    }
    $base = git rev-parse HEAD
    if ($LASTEXITCODE -ne 0 -or $base -notmatch '^([0-9a-f]{40}|[0-9a-f]{64})$') { throw 'Cannot identify HEAD.' }
    $exchange = Join-Path $root '.exchange'
    New-Item -ItemType Directory -Path $exchange -Force | Out-Null
    $stamp = Get-Date -Format 'yyyyMMdd-HHmmss-fff'
    $archive = Join-Path $exchange "AltoMultiModalCorridor-$($base.Substring(0,12))-$stamp.zip"
    if (Test-Path -LiteralPath $archive) { throw 'Archive already exists.' }
    try {
        git archive --format=zip --prefix=AltoMultiModalCorridor/ "--output=$archive" $base
        if ($LASTEXITCODE -ne 0) { throw 'git archive failed.' }
    } catch {
        if (Test-Path -LiteralPath $archive) { Remove-Item -LiteralPath $archive }
        throw
    }
    Write-Host "Base commit: $base"
    Write-Host "Upload this ZIP to ChatGPT: $archive"
} finally { Pop-Location }
