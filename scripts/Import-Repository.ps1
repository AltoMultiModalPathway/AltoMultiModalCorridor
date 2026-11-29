# Import a returned change-package ZIP, not a full source snapshot.
[CmdletBinding()]
param(
    [Parameter(Mandatory=$true)][string]$PackagePath,
    [switch]$CheckOnly
)
$ErrorActionPreference = 'Stop'
$package = (Resolve-Path -LiteralPath $PackagePath).Path
$root = Split-Path -Parent $PSScriptRoot
$temp = $null
Push-Location -LiteralPath $root
try {
    $top = git rev-parse --show-toplevel
    if ($LASTEXITCODE -ne 0 -or (Resolve-Path -LiteralPath $top).Path -ne (Resolve-Path -LiteralPath $root).Path) { throw 'An actual repository clone is required.' }
    $branch = git branch --show-current
    if ($LASTEXITCODE -ne 0 -or [string]::IsNullOrWhiteSpace($branch) -or $branch -eq 'main') { throw 'Use a named review branch, not main or detached HEAD.' }
    $status = @(git status --porcelain --untracked-files=all)
    if ($LASTEXITCODE -ne 0 -or $status.Count -ne 0) { throw 'Working tree must be clean; review git status first.' }
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    $zip = [System.IO.Compression.ZipFile]::OpenRead($package)
    try {
        $baseEntries = @($zip.Entries | Where-Object { $_.FullName -ceq 'base-commit.txt' })
        $patchEntries = @($zip.Entries | Where-Object { $_.FullName -ceq 'changes.patch' })
        if ($zip.Entries.Count -ne 2 -or $baseEntries.Count -ne 1 -or $patchEntries.Count -ne 1) { throw 'Expected exactly base-commit.txt and changes.patch at the ZIP root.' }
        if ($baseEntries[0].Length -gt 128 -or $patchEntries[0].Length -eq 0 -or $patchEntries[0].Length -gt 200MB) { throw 'Invalid package entry size.' }
        $reader = [System.IO.StreamReader]::new($baseEntries[0].Open())
        try { $base = $reader.ReadToEnd().Trim() } finally { $reader.Dispose() }
        if ($base -notmatch '^([0-9a-f]{40}|[0-9a-f]{64})$') { throw 'Invalid base commit.' }
        $head = git rev-parse HEAD
        if ($LASTEXITCODE -ne 0 -or $head -ne $base) { throw "Base mismatch. Package: $base; local HEAD: $head. Export a fresh snapshot; do not force the import." }
        $temp = Join-Path ([System.IO.Path]::GetTempPath()) ('alto-import-' + [guid]::NewGuid().ToString('N'))
        New-Item -ItemType Directory -Path $temp | Out-Null
        $patch = Join-Path $temp 'changes.patch'
        [System.IO.Compression.ZipFileExtensions]::ExtractToFile($patchEntries[0], $patch)
    } finally { $zip.Dispose() }
    git apply --stat --summary -- "$patch"
    if ($LASTEXITCODE -ne 0) { throw 'Cannot read change summary.' }
    git apply --index --check -- "$patch"
    if ($LASTEXITCODE -ne 0) { throw 'Patch check failed. No patch was applied.' }
    if ($CheckOnly) { Write-Host 'Check passed. No changes applied.'; return }
    if ((Read-Host 'Apply and stage these changes for review? Type YES to continue') -cne 'YES') { Write-Host 'Cancelled.'; return }
    $status = @(git status --porcelain --untracked-files=all)
    if ($LASTEXITCODE -ne 0 -or $status.Count -ne 0) { throw 'Working tree changed during review; stopping.' }
    $head = git rev-parse HEAD
    if ($LASTEXITCODE -ne 0 -or $head -ne $base) { throw 'HEAD changed during review; stopping.' }
    git apply --index -- "$patch"
    if ($LASTEXITCODE -ne 0) { throw 'Import failed. Inspect git status before retrying.' }
    Write-Host 'Changes staged locally. Review git diff --cached and preview Jekyll. Nothing committed or pushed.'
    git status --short
} finally {
    if ($temp -and (Test-Path -LiteralPath $temp)) { Remove-Item -LiteralPath $temp -Recurse -Force }
    Pop-Location
}
