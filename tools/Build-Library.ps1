#Requires -Version 5.1
<#
.SYNOPSIS
    Check the catalogue without running any endpoint scripts.
    Use -UpdateReadme to refresh the table and -Build to create release ZIPs.
#>
[CmdletBinding()]
param([switch]$UpdateReadme, [switch]$Build)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
$root = Split-Path -Path $PSScriptRoot -Parent
$library = Join-Path $root 'remediations'
$utf8 = [Text.UTF8Encoding]::new($false, $true)
$repo = 'https://github.com/JordanIRL/Remediations'
$slugs = @{}
$items = @()
$allowed = @('manifest.json', 'README.md', 'LICENSE', 'Detect.ps1', 'Remediate.ps1', 'Publish-Remediation.ps1')

function Test-ScriptFile([string]$Path) {
    $text = [IO.File]::ReadAllText($Path, $utf8)
    if ([string]::IsNullOrWhiteSpace($text)) { throw "Empty script in $Path" }
    $tokens = $errorsFound = $null
    $null = [Management.Automation.Language.Parser]::ParseFile($Path, [ref]$tokens, [ref]$errorsFound)
    if ($errorsFound.Count) { throw "Parse failed in $Path. $($errorsFound[0].Message)" }
}

function Get-PackageDirectories([string]$Path) {
    foreach ($entry in Get-ChildItem -LiteralPath $Path -Force) {
        if (!$entry.PSIsContainer -or $entry.Name -cnotmatch '^[a-z0-9]+(-[a-z0-9]+)*$' -or
            ($entry.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
            throw "Expected a lowercase category or package directory at $($entry.FullName)"
        }
        $entry
    }
}

foreach ($group in Get-PackageDirectories $library) {
    foreach ($dir in Get-PackageDirectories $group.FullName) {
        $slug = $dir.Name
        if ($slugs.ContainsKey($slug)) { throw "Duplicate slug $slug" }
        $slugs[$slug] = $true
        $files = @(Get-ChildItem -LiteralPath $dir.FullName -Force)
        $names = @($files | ForEach-Object { $_.Name })
        foreach ($file in $files) {
            if ($file.PSIsContainer -or $file.Name -cnotin $allowed -or
                ($file.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
                throw "Unexpected file or link in $slug. Review $($file.Name) before sharing."
            }
            if ($file.Length -eq 0) { throw "Empty file $($file.FullName)" }
            if ($file.Extension -eq '.ps1') { Test-ScriptFile $file.FullName }
        }
        foreach ($required in 'manifest.json','README.md','LICENSE','Detect.ps1') {
            if ($names -cnotcontains $required) { throw "$slug needs $required" }
        }
        $data = [IO.File]::ReadAllText((Join-Path $dir.FullName 'manifest.json'), $utf8) | ConvertFrom-Json
        foreach ($field in 'name','category','impact','context','architecture','version') {
            $value = $data.$field
            if ($value -isnot [string] -or [string]::IsNullOrWhiteSpace($value) -or $value -match '[\r\n<>\[\]]' -or
                ($field -ne 'name' -and $value.Contains('|'))) {
                throw "Invalid $field in $slug"
            }
        }
        if ($data.version -cnotmatch '^[0-9]+\.[0-9]+\.[0-9]+$') { throw "Invalid version in $slug" }
        if ($data.context -cnotin 'SYSTEM','User' -or $data.architecture -cnotin '64-bit','32-bit') {
            throw "Check context and architecture in $slug"
        }
        $folder = "remediations/$($group.Name)/$slug"
        $release = "$slug-v$($data.version)"
        $include = @('Detect.ps1','README.md','LICENSE')
        $displayName = $data.name
        if ($group.Name -eq 'app-removal') { $displayName = $displayName -creplace '^Remove ', '' }
        $label = $displayName.Replace('|', '&#124;')
        if ($names -ccontains 'Remediate.ps1') { $include += 'Remediate.ps1' }
        else { $label += ' (detection only)' }
        $link = "$repo/releases/download/$release/$release.zip"
        $items += [pscustomobject]@{
            Category = $data.category
            Name = $displayName
            Row = "| **[$label]($folder)**<br><sub>$($data.category) &middot; $($data.context) &middot; $($data.architecture)</sub> | $($data.impact) | [ZIP v$($data.version)]($link) |"
            Folder = $dir.FullName
            Release = $release
            Include = $include
        }
    }
}
if (!$items.Count) { throw 'No packages found.' }

$readme = Join-Path $root 'README.md'
$original = [IO.File]::ReadAllText($readme, $utf8).Replace([Environment]::NewLine, [string][char]10)
$start = '<!-- catalog:start -->'
$end = '<!-- catalog:end -->'
$first = $original.IndexOf($start)
$last = $original.IndexOf($end)
if ($first -lt 0 -or $last -le $first) { throw 'Missing README catalogue markers.' }
$table = @($start, '', '| Package | Impact | Release |', '| --- | --- | --- |')
$table += @($items | Sort-Object Category,Name | ForEach-Object { $_.Row })
$table += @('', $end)
$updated = $original.Substring(0,$first) + ($table -join [char]10) + $original.Substring($last + $end.Length)
if ($updated -cne $original) {
    if (!$UpdateReadme) { throw 'Catalogue is stale. Run tools/Build-Library.ps1 -UpdateReadme.' }
    [IO.File]::WriteAllText($readme, $updated, $utf8)
}

if ($Build) {
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    $dist = [IO.Directory]::CreateDirectory((Join-Path $root 'dist')).FullName
    foreach ($item in $items) {
        $name = $item.Release + '.zip'
        $path = Join-Path $dist $name
        $buffer = [IO.MemoryStream]::new()
        try {
            $archive = [IO.Compression.ZipArchive]::new($buffer, [IO.Compression.ZipArchiveMode]::Create, $true)
            try {
                foreach ($file in $item.Include) {
                    $entry = $archive.CreateEntry($file)
                    $entry.LastWriteTime = [DateTimeOffset]::new(2000,1,1,0,0,0,[TimeSpan]::Zero)
                    $bytes = [IO.File]::ReadAllBytes((Join-Path $item.Folder $file))
                    $stream = $entry.Open()
                    try { $stream.Write($bytes, 0, $bytes.Length) } finally { $stream.Dispose() }
                }
            } finally { $archive.Dispose() }
            [IO.File]::WriteAllBytes($path, $buffer.ToArray())
        } finally { $buffer.Dispose() }
        $hash = (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash.ToLowerInvariant()
        [IO.File]::WriteAllText("$path.sha256", "$hash  $name" + [char]10, $utf8)
        Write-Output "$hash  $name"
    }
}
Write-Output "Checked $($items.Count) package(s) with PowerShell $($PSVersionTable.PSVersion)."
