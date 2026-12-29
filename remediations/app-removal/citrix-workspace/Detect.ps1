<#
.SYNOPSIS
Finds all matching versions of Citrix Workspace in user profiles and on the whole PC.

.DESCRIPTION
The detection script of an Intune remediation. It exits with 1 when it finds a copy, so Intune runs
Remediate.ps1. It exits with 0 after a complete scan finds none, or 2 if the scan was incomplete and found none.

Run it as System in 64-bit PowerShell: in Intune, turn off "Run this script using the logged-on credentials"
and turn on "Run script in 64-bit PowerShell".

Built from Citrix Workspace 26.10.0. The package version does not limit detection.
#>

$appName = 'Citrix Workspace'
# User: copies people installed for themselves, in their own profile. All: every copy, including ones installed for the PC.
$scope = 'All'

# Match the product name and publisher. A missing publisher needs independent evidence.
$nameRules = @(
    @{ Pattern = '^(?:Citrix Systems +)?Citrix Workspace(?:\s*(?:\u00AE|\u2122|\(R\)|\(TM\)))?(?:(?:[\s_-]+\(?|\()(?:v(?:ersion)?\.?\s*)?(?<number>\d+(?:\.\d+)*)\)?|\s*\(?(?:x86|x64|amd64|arm64|(?:32|64)[ -]?bit)(?:[\s,]+(?:x86|x64|amd64|arm64|(?:32|64)[ -]?bit))?(?:\s+(?:edition|[A-Za-z]{2,3}-[A-Za-z]{2,4}|[A-Za-z]{2}(?=\))))?\)?(?:[\s_-]+\(?|\()(?:v(?:ersion)?\.?\s*)?(?<number>\d+(?:\.\d+)*)\)?)?(?:(?:[\s_-]+\(?(?:LTSR|LTS|ESR|CR|CU\d+|SP\d+|Update\s+\d+|Hotfix\s+\d+|R\d+)\)?)+)?(?:\s*\(?(?:x86|x64|amd64|arm64|(?:32|64)[ -]?bit)(?:[\s,]+(?:x86|x64|amd64|arm64|(?:32|64)[ -]?bit))?(?:\s+(?:edition|[A-Za-z]{2,3}-[A-Za-z]{2,4}|[A-Za-z]{2}(?=\))))?\)?)?(?: +\((?:User|Machine|System|All Users)\))?$'; Publisher = '^\s*(?:Citrix Systems|Cloud Software Group|Citrix)(?:[\s,]+(?:Inc(?:orporated)?|Corp(?:oration)?|L(?:td|imited)|LLC|GmbH|AG|AB|Co|Company|S\.?A\.?|B\.?V\.?|N\.?V\.?|UAB|Pte\.?|Pty\.?|PLC|SE|Oy|S\.?r\.?l\.?|A/S)\.?){0,3}\s*$'; Type = ''; Arguments = '/silent /uninstall'; AdditionalArguments = '' }
    @{ Pattern = '^Citrix Workspace(?:\s*(?:\u00AE|\u2122|\(R\)|\(TM\)))?(?:(?:[\s_-]+\(?|\()(?:v(?:ersion)?\.?\s*)?(?<number>\d+(?:\.\d+)*)\)?|\s*\(?(?:x86|x64|amd64|arm64|(?:32|64)[ -]?bit)(?:[\s,]+(?:x86|x64|amd64|arm64|(?:32|64)[ -]?bit))?(?:\s+(?:edition|[A-Za-z]{2,3}-[A-Za-z]{2,4}|[A-Za-z]{2}(?=\))))?\)?(?:[\s_-]+\(?|\()(?:v(?:ersion)?\.?\s*)?(?<number>\d+(?:\.\d+)*)\)?)?(?:(?:[\s_-]+\(?(?:LTSR|LTS|ESR|CR|CU\d+|SP\d+|Update\s+\d+|Hotfix\s+\d+|R\d+)\)?)+)?(?:\s*\(?(?:x86|x64|amd64|arm64|(?:32|64)[ -]?bit)(?:[\s,]+(?:x86|x64|amd64|arm64|(?:32|64)[ -]?bit))?(?:\s+(?:edition|[A-Za-z]{2,3}-[A-Za-z]{2,4}|[A-Za-z]{2}(?=\))))?\)?)?(?: +\((?:User|Machine|System|All Users)\))?$'; Publisher = '^\s*(?:Citrix Systems|Cloud Software Group|Citrix)(?:[\s,]+(?:Inc(?:orporated)?|Corp(?:oration)?|L(?:td|imited)|LLC|GmbH|AG|AB|Co|Company|S\.?A\.?|B\.?V\.?|N\.?V\.?|UAB|Pte\.?|Pty\.?|PLC|SE|Oy|S\.?r\.?l\.?|A/S)\.?){0,3}\s*$'; Type = ''; Arguments = '/silent /uninstall'; AdditionalArguments = '' }
    @{ Pattern = '^Citrix Secure Access Endpoint Analysis(?:\s*(?:\u00AE|\u2122|\(R\)|\(TM\)))?(?:(?:[\s_-]+\(?|\()(?:v(?:ersion)?\.?\s*)?(?<number>\d+(?:\.\d+)*)\)?|\s*\(?(?:x86|x64|amd64|arm64|(?:32|64)[ -]?bit)(?:[\s,]+(?:x86|x64|amd64|arm64|(?:32|64)[ -]?bit))?(?:\s+(?:edition|[A-Za-z]{2,3}-[A-Za-z]{2,4}|[A-Za-z]{2}(?=\))))?\)?(?:[\s_-]+\(?|\()(?:v(?:ersion)?\.?\s*)?(?<number>\d+(?:\.\d+)*)\)?)?(?:(?:[\s_-]+\(?(?:LTSR|LTS|ESR|CR|CU\d+|SP\d+|Update\s+\d+|Hotfix\s+\d+|R\d+)\)?)+)?(?:\s*\(?(?:x86|x64|amd64|arm64|(?:32|64)[ -]?bit)(?:[\s,]+(?:x86|x64|amd64|arm64|(?:32|64)[ -]?bit))?(?:\s+(?:edition|[A-Za-z]{2,3}-[A-Za-z]{2,4}|[A-Za-z]{2}(?=\))))?\)?)?(?: +\((?:User|Machine|System|All Users)\))?$'; Publisher = '^\s*(?:Citrix Systems|Cloud Software Group|Citrix)(?:[\s,]+(?:Inc(?:orporated)?|Corp(?:oration)?|L(?:td|imited)|LLC|GmbH|AG|AB|Co|Company|S\.?A\.?|B\.?V\.?|N\.?V\.?|UAB|Pte\.?|Pty\.?|PLC|SE|Oy|S\.?r\.?l\.?|A/S)\.?){0,3}\s*$'; Type = ''; Arguments = $null; AdditionalArguments = '' }
    @{ Pattern = '^Zoom VDI Plugin Management(?:\s*(?:\u00AE|\u2122|\(R\)|\(TM\)))?(?:(?:[\s_-]+\(?|\()(?:v(?:ersion)?\.?\s*)?(?<number>\d+(?:\.\d+)*)\)?|\s*\(?(?:x86|x64|amd64|arm64|(?:32|64)[ -]?bit)(?:[\s,]+(?:x86|x64|amd64|arm64|(?:32|64)[ -]?bit))?(?:\s+(?:edition|[A-Za-z]{2,3}-[A-Za-z]{2,4}|[A-Za-z]{2}(?=\))))?\)?(?:[\s_-]+\(?|\()(?:v(?:ersion)?\.?\s*)?(?<number>\d+(?:\.\d+)*)\)?)?(?:(?:[\s_-]+\(?(?:LTSR|LTS|ESR|CR|CU\d+|SP\d+|Update\s+\d+|Hotfix\s+\d+|R\d+)\)?)+)?(?:\s*\(?(?:x86|x64|amd64|arm64|(?:32|64)[ -]?bit)(?:[\s,]+(?:x86|x64|amd64|arm64|(?:32|64)[ -]?bit))?(?:\s+(?:edition|[A-Za-z]{2,3}-[A-Za-z]{2,4}|[A-Za-z]{2}(?=\))))?\)?)?(?: +\((?:User|Machine|System|All Users)\))?$'; Publisher = '^\s*Zoom Communications(?:[\s,]+(?:Inc(?:orporated)?|Corp(?:oration)?|L(?:td|imited)|LLC|GmbH|AG|AB|Co|Company|S\.?A\.?|B\.?V\.?|N\.?V\.?|UAB|Pte\.?|Pty\.?|PLC|SE|Oy|S\.?r\.?l\.?|A/S)\.?){0,3}\s*$'; Type = ''; Arguments = $null; AdditionalArguments = '' }
    @{ Pattern = '^Microsoft Teams VDI Citrix plugin(?:\s*(?:\u00AE|\u2122|\(R\)|\(TM\)))?(?:(?:[\s_-]+\(?|\()(?:v(?:ersion)?\.?\s*)?(?<number>\d+(?:\.\d+)*)\)?|\s*\(?(?:x86|x64|amd64|arm64|(?:32|64)[ -]?bit)(?:[\s,]+(?:x86|x64|amd64|arm64|(?:32|64)[ -]?bit))?(?:\s+(?:edition|[A-Za-z]{2,3}-[A-Za-z]{2,4}|[A-Za-z]{2}(?=\))))?\)?(?:[\s_-]+\(?|\()(?:v(?:ersion)?\.?\s*)?(?<number>\d+(?:\.\d+)*)\)?)?(?:(?:[\s_-]+\(?(?:LTSR|LTS|ESR|CR|CU\d+|SP\d+|Update\s+\d+|Hotfix\s+\d+|R\d+)\)?)+)?(?:\s*\(?(?:x86|x64|amd64|arm64|(?:32|64)[ -]?bit)(?:[\s,]+(?:x86|x64|amd64|arm64|(?:32|64)[ -]?bit))?(?:\s+(?:edition|[A-Za-z]{2,3}-[A-Za-z]{2,4}|[A-Za-z]{2}(?=\))))?\)?)?(?: +\((?:User|Machine|System|All Users)\))?$'; Publisher = '^\s*Microsoft(?:[\s,]+(?:Inc(?:orporated)?|Corp(?:oration)?|L(?:td|imited)|LLC|GmbH|AG|AB|Co|Company|S\.?A\.?|B\.?V\.?|N\.?V\.?|UAB|Pte\.?|Pty\.?|PLC|SE|Oy|S\.?r\.?l\.?|A/S)\.?){0,3}\s*$'; Type = ''; Arguments = $null; AdditionalArguments = '' }
    @{ Pattern = '^Citrix Browser Content Redirection Plug-in(?:\s*(?:\u00AE|\u2122|\(R\)|\(TM\)))?(?:(?:[\s_-]+\(?|\()(?:v(?:ersion)?\.?\s*)?(?<number>\d+(?:\.\d+)*)\)?|\s*\(?(?:x86|x64|amd64|arm64|(?:32|64)[ -]?bit)(?:[\s,]+(?:x86|x64|amd64|arm64|(?:32|64)[ -]?bit))?(?:\s+(?:edition|[A-Za-z]{2,3}-[A-Za-z]{2,4}|[A-Za-z]{2}(?=\))))?\)?(?:[\s_-]+\(?|\()(?:v(?:ersion)?\.?\s*)?(?<number>\d+(?:\.\d+)*)\)?)?(?:(?:[\s_-]+\(?(?:LTSR|LTS|ESR|CR|CU\d+|SP\d+|Update\s+\d+|Hotfix\s+\d+|R\d+)\)?)+)?(?:\s*\(?(?:x86|x64|amd64|arm64|(?:32|64)[ -]?bit)(?:[\s,]+(?:x86|x64|amd64|arm64|(?:32|64)[ -]?bit))?(?:\s+(?:edition|[A-Za-z]{2,3}-[A-Za-z]{2,4}|[A-Za-z]{2}(?=\))))?\)?)?(?: +\((?:User|Machine|System|All Users)\))?$'; Publisher = '^\s*(?:Citrix Systems|Cloud Software Group|Citrix)(?:[\s,]+(?:Inc(?:orporated)?|Corp(?:oration)?|L(?:td|imited)|LLC|GmbH|AG|AB|Co|Company|S\.?A\.?|B\.?V\.?|N\.?V\.?|UAB|Pte\.?|Pty\.?|PLC|SE|Oy|S\.?r\.?l\.?|A/S)\.?){0,3}\s*$'; Type = ''; Arguments = $null; AdditionalArguments = '' }
)

# Windows Installer product codes, and upgrade codes in the packed form Windows Installer keeps them in.
$productCodes = @('{8B999C3F-8A04-43D6-889B-3C9D281887E4}', '{986E7997-F252-4ADF-B165-BEDF80604CA2}', '{9AD8689A-F150-46CC-9B7F-181E35A570C7}')
$upgradeCodes = @('3B1703EC51262D142BF8E2D4BEFAB766')
$msixPackages = @()
$bundleFile = ''
# The app's own key under Uninstall, when its installer writes no publisher there. Empty otherwise.
$entryKey = ''
$scanProblems = [System.Collections.Generic.List[string]]::new()

$ErrorActionPreference = 'Stop'

# Intune runs remediation scripts in 32-bit PowerShell unless told otherwise, which sees another registry and Program Files.
if ([System.Environment]::Is64BitOperatingSystem -and ![System.Environment]::Is64BitProcess)
{
    $powerShell = Join-Path -Path $env:WINDIR -ChildPath 'SysNative\WindowsPowerShell\v1.0\powershell.exe'
    & $powerShell -NoProfile -NonInteractive -ExecutionPolicy Bypass -File $PSCommandPath
    exit $LASTEXITCODE
}

$identity = [System.Security.Principal.WindowsIdentity]::GetCurrent()
$principal = [System.Security.Principal.WindowsPrincipal]$identity
$elevated = $principal.IsInRole([System.Security.Principal.WindowsBuiltInRole]::Administrator)
if (!$elevated)
{
    Write-Output 'Not checked: run this script as System. In Intune, turn off "Run this script using the logged-on credentials".'
    exit 2
}

function ConvertFrom-PackedGuid([System.String]$Packed)
{
    # Windows Installer keeps codes with the characters of each part of the GUID in reverse order.
    if ($Packed -notmatch '^[0-9A-Fa-f]{32}$') { return $null }
    $order = 7, 6, 5, 4, 3, 2, 1, 0, 11, 10, 9, 8, 15, 14, 13, 12, 17, 16, 19, 18, 21, 20, 23, 22, 25, 24, 27, 26, 29, 28, 31, 30
    $hex = -join ($order | ForEach-Object { $Packed[$_] })
    return ('{{{0}-{1}-{2}-{3}-{4}}}' -f $hex.Substring(0, 8), $hex.Substring(8, 4), $hex.Substring(12, 4), $hex.Substring(16, 4), $hex.Substring(20, 12)).ToUpperInvariant()
}

function Invoke-RegUtility([System.String]$Arguments)
{
    $psi = [System.Diagnostics.ProcessStartInfo]::new("$env:WINDIR\System32\reg.exe", $Arguments)
    $psi.UseShellExecute = $false
    $psi.CreateNoWindow = $true
    $psi.WindowStyle = [System.Diagnostics.ProcessWindowStyle]::Hidden
    $proc = $null
    try
    {
        $proc = [System.Diagnostics.Process]::Start($psi)
        if (!$proc) { return -1 }
        if (!$proc.WaitForExit(30000))
        {
            try { $proc.Kill() } catch { }
            return 1460
        }
        return $proc.ExitCode
    }
    finally
    {
        if ($proc) { $proc.Dispose() }
    }
}

function Clear-StaleUserHiveMount
{
    try
    {
        $hku = [Microsoft.Win32.Registry]::Users
        foreach ($sub in @($hku.GetSubKeyNames()))
        {
            if ($sub -notmatch '\APackwrightScan_[0-9a-f]{32}\z') { continue }
            try { $null = Invoke-RegUtility -Arguments "unload `"HKU\$sub`"" } catch { }
        }
    }
    catch { }
}

function Get-UserHive
{
    Clear-StaleUserHiveMount
    $profileList = 'Registry::HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\ProfileList'
    $profiles = @()
    try { $profiles = @(Get-ChildItem -LiteralPath $profileList -ErrorAction Stop) }
    catch { $scanProblems.Add('Could not read the Windows profile list.'); return }
    $canLog = $null -ne (Get-Command -Name 'Write-Log' -ErrorAction SilentlyContinue)
    try
    {
        foreach ($profileKey in $profiles)
        {
            $sid = $profileKey.PSChildName
            if ($sid -notmatch '^S-1-(5-21|12-1)(-\d+){4}$') { continue }
            try
            {
                # Skip temporary (0x80), pending-delete (0x20), and corrupt (0x800) profile entries.
                $state = $profileKey.GetValue('State')
                if ($null -ne $state -and (([int]$state) -band 0x08A0)) { continue }

                $profilePath = ([string]$profileKey.GetValue('ProfileImagePath')).TrimEnd('\')
                if (!$profilePath) { continue }
                if (!(Test-Path -LiteralPath $profilePath -PathType Container -ErrorAction Stop)) { continue }

                $liveRoot = "Registry::HKEY_USERS\$sid"
                if (Test-Path -LiteralPath $liveRoot -ErrorAction Stop)
                {
                    [pscustomobject]@{ Sid = $sid; ProfilePath = $profilePath; Root = $liveRoot; HiveFile = $null; Loaded = $false; MountName = $null; HasLeftovers = $false }
                }
                else
                {
                    $hiveFile = Join-Path -Path $profilePath -ChildPath 'NTUSER.DAT'
                    if (!(Test-Path -LiteralPath $hiveFile -PathType Leaf -ErrorAction Stop))
                    {
                        if ($canLog) { Write-Log "Skipped profile $sid because NTUSER.DAT is missing in $profilePath." }
                        continue
                    }
                    [pscustomobject]@{ Sid = $sid; ProfilePath = $profilePath; Root = $null; HiveFile = $hiveFile; Loaded = $false; MountName = $null; HasLeftovers = $false }
                }
            }
            catch { $scanProblems.Add("Could not inspect Windows user profile ${sid}: $($_.Exception.Message)") }
        }
    }
    finally
    {
        foreach ($profileKey in $profiles)
        {
            if ($profileKey -is [System.IDisposable]) { try { $profileKey.Dispose() } catch { } }
        }
    }
}

function Mount-UserHive($Hive)
{
    if (!$Hive) { return $false }
    if ($Hive.Root) { return $true }
    $liveRoot = "Registry::HKEY_USERS\$($Hive.Sid)"
    if (Test-Path -LiteralPath $liveRoot -ErrorAction SilentlyContinue)
    {
        $Hive.Root = $liveRoot
        $Hive.Loaded = $false
        $Hive.MountName = $null
        return $true
    }
    if (!$Hive.HiveFile -or !(Test-Path -LiteralPath $Hive.HiveFile -PathType Leaf -ErrorAction SilentlyContinue)) { return $false }

    $mountName = 'PackwrightScan_' + [guid]::NewGuid().ToString('N')
    for ($attempt = 1; $attempt -le 3; $attempt++)
    {
        $code = Invoke-RegUtility -Arguments "load `"HKU\$mountName`" `"$($Hive.HiveFile)`""
        if ($code -eq 0)
        {
            $Hive.Root = "Registry::HKEY_USERS\$mountName"
            $Hive.MountName = $mountName
            $Hive.Loaded = $true
            return $true
        }
        if (Test-Path -LiteralPath $liveRoot -ErrorAction SilentlyContinue)
        {
            $Hive.Root = $liveRoot
            $Hive.MountName = $null
            $Hive.Loaded = $false
            return $true
        }
        if ($attempt -lt 3) { Start-Sleep -Milliseconds (500 * $attempt) }
    }
    $scanProblems.Add("Could not load offline user registry for $($Hive.Sid).")
    return $false
}

function Dismount-UserHive($Hives)
{
    foreach ($hive in @($Hives | Where-Object { $_ -and $_.Loaded }))
    {
        $keyName = if ($hive.PSObject.Properties['MountName'] -and $hive.MountName) { $hive.MountName } else { $hive.Sid }
        $unloaded = $false
        for ($attempt = 1; $attempt -le 5; $attempt++)
        {
            try
            {
                [System.GC]::Collect()
                [System.GC]::WaitForPendingFinalizers()
                [System.GC]::Collect()
                [System.GC]::WaitForPendingFinalizers()
                $code = Invoke-RegUtility -Arguments "unload `"HKU\$keyName`""
                if ($code -eq 0 -or !(Test-Path -LiteralPath "Registry::HKEY_USERS\$keyName" -ErrorAction SilentlyContinue))
                {
                    $unloaded = $true
                    break
                }
            }
            catch { }
            if ($attempt -lt 5) { Start-Sleep -Milliseconds (250 + (250 * $attempt)) }
        }
        if ($unloaded)
        {
            $hive.Loaded = $false
            if ($hive.PSObject.Properties['MountName'] -and $hive.MountName)
            {
                $hive.Root = $null
                $hive.MountName = $null
            }
        }
        else
        {
            $scanProblems.Add("Could not unload temporary user registry for $($hive.Sid).")
        }
    }
}

function Get-RegistryStringValue($Key, [System.String]$Name, [switch]$DoNotExpand)
{
    if ($DoNotExpand -and $Key -is [Microsoft.Win32.RegistryKey])
    {
        return [string]$Key.GetValue($Name, $null, [Microsoft.Win32.RegistryValueOptions]::DoNotExpandEnvironmentNames)
    }
    return [string]$Key.GetValue($Name)
}

function Get-ProductCodes($Hive)
{
    # Never mix MSI registrations from one profile with another profile or the machine.
    $codes = [System.Collections.Generic.HashSet[string]]::new([System.StringComparer]::OrdinalIgnoreCase)
    foreach ($code in $productCodes) { $null = $codes.Add($code) }
    $roots = if ($Hive) { "$($Hive.Root)\Software\Microsoft\Installer\UpgradeCodes" }
        else { 'Registry::HKEY_LOCAL_MACHINE\SOFTWARE\Classes\Installer\UpgradeCodes', 'Registry::HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Installer\UpgradeCodes' }
    foreach ($root in $roots)
    {
        foreach ($upgradeCode in $upgradeCodes)
        {
            $related = $null
            try
            {
                $related = Get-Item -LiteralPath "$root\$upgradeCode" -ErrorAction Stop
                if (!$related) { continue }
                foreach ($packed in $related.GetValueNames())
                {
                    $code = ConvertFrom-PackedGuid $packed
                    if ($code) { $null = $codes.Add($code) }
                }
            }
            catch [System.Management.Automation.ItemNotFoundException] { continue }
            catch { $scanProblems.Add('Could not read an MSI upgrade registration.') }
            finally
            {
                if ($related -is [System.IDisposable]) { try { $related.Dispose() } catch { } }
            }
        }
    }
    return ,$codes
}

function Expand-CopyPath([System.String]$Path, $Hive)
{
    # Paths in a user's entry mean that user's folders, not System's.
    if (!$Path) { return $Path }
    if ($Hive)
    {
        $Path = $Path -replace '%USERPROFILE%', $Hive.ProfilePath.Replace('$', '$$')
        $Path = $Path -replace '%LOCALAPPDATA%', (Join-Path -Path $Hive.ProfilePath -ChildPath 'AppData\Local').Replace('$', '$$')
        $Path = $Path -replace '%APPDATA%', (Join-Path -Path $Hive.ProfilePath -ChildPath 'AppData\Roaming').Replace('$', '$$')
        $safeMachine = @{
            '%ProgramFiles%' = [Environment]::GetFolderPath('ProgramFiles')
            '%ProgramFiles(x86)%' = [Environment]::GetFolderPath('ProgramFilesX86')
            '%ProgramData%' = [Environment]::GetFolderPath('CommonApplicationData')
            '%ALLUSERSPROFILE%' = $env:ALLUSERSPROFILE
            '%CommonProgramFiles%' = [Environment]::GetFolderPath('CommonProgramFiles')
            '%CommonProgramFiles(x86)%' = [Environment]::GetFolderPath('CommonProgramFilesX86')
            '%SystemRoot%' = $env:SystemRoot
            '%WINDIR%' = $env:WINDIR
            '%SystemDrive%' = $env:SystemDrive
            '%PUBLIC%' = $env:PUBLIC
        }
        foreach ($entry in $safeMachine.GetEnumerator())
        {
            if ($entry.Value)
            {
                $Path = $Path -replace [regex]::Escape($entry.Key), $entry.Value.Replace('$', '$$')
            }
        }
        # Reject remaining unknown per-user environment variables (such as %TEMP%) without breaking literal percent signs.
        if ($Path -match '%[A-Za-z_][A-Za-z0-9_()\-\.]*%') { return $null }
        return $Path
    }

    return [System.Environment]::ExpandEnvironmentVariables($Path)
}

function Test-PublisherEvidence($Key, $Rule, $Hive)
{
    # Some bundles omit Publisher. Require a signed installer for this product instead.
    $isProfileTask = [bool](Get-Variable -Name ProfileOwner -ValueOnly -ErrorAction SilentlyContinue)
    foreach ($field in 'BundleCachePath', 'QuietUninstallString', 'UninstallString', 'CachedInstaller')
    {
        $command = if ($field -eq 'CachedInstaller')
        {
            if (!$bundleFile -or $Key.PSChildName -notmatch '^\{[a-f0-9]{8}(?:-[a-f0-9]{4}){3}-[a-f0-9]{12}\}$') { continue }
            if ($Hive)
            {
                Join-Path -Path $Hive.ProfilePath -ChildPath "AppData\Local\Package Cache\$($Key.PSChildName)\$bundleFile"
            }
            else
            {
                "$env:ProgramData\Package Cache\$($Key.PSChildName)\$bundleFile"
            }
        }
        else
        {
            Get-RegistryStringValue -Key $Key -Name $field -DoNotExpand:([bool]$Hive)
        }
        $command = Expand-CopyPath -Path $command -Hive $Hive
        if ($command -notmatch '^\s*"?([a-z]:\\[^":]+?\.exe)(?:"|\s|/|-|$)') { continue }
        $file = $Matches[1]
        if ($file -match '\\\.\.?(\\|$)') { continue }
        if ($Hive -and !$isProfileTask)
        {
            $inOwnProfile = $file.StartsWith($Hive.ProfilePath + '\', [System.StringComparison]::OrdinalIgnoreCase)
            $inProgramFiles = $false
            foreach ($pfRoot in @([Environment]::GetFolderPath('ProgramFiles'), [Environment]::GetFolderPath('ProgramFilesX86')))
            {
                if ($pfRoot -and $file.StartsWith($pfRoot.TrimEnd('\') + '\', [System.StringComparison]::OrdinalIgnoreCase)) { $inProgramFiles = $true; break }
            }
            if (!$inOwnProfile -and !$inProgramFiles) { continue }
        }
        try
        {
            $item = Get-Item -LiteralPath $file -Force -ErrorAction Stop
            $product = $item.VersionInfo.ProductName
            if (!$product) { continue }
            if ($product -notmatch $Rule.Pattern)
            {
                # The entry may use the short form of the bundle's signed product name.
                $short = $product -replace ' (Installer|Setup)(?= +(?:\d|\()|$)', ''
                if ($short -notmatch $Rule.Pattern) { continue }
            }
            $signature = Get-AuthenticodeSignature -LiteralPath $file -ErrorAction Stop
            if ($signature.Status -eq 'Valid' -and $signature.SignerCertificate -and $signature.SignerCertificate.GetNameInfo('SimpleName', $false) -match $Rule.Publisher) { return $true }
        }
        catch [System.Management.Automation.ItemNotFoundException] { continue }
        catch { $scanProblems.Add('Could not verify an installer publisher.') }
    }
    return $false
}

function Get-InstalledCopy($Hives)
{
    $places = [System.Collections.Generic.List[object]]::new()
    if ($scope -eq 'All')
    {
        $places.Add([pscustomobject]@{ Root = 'Registry::HKEY_LOCAL_MACHINE'; Hive = $null })

        # Some installers, such as Python's, register an install for the whole PC under the account that ran them. For
        # a package from Intune that's the System account.
        $places.Add([pscustomobject]@{ Root = 'Registry::HKEY_USERS\S-1-5-18'; Hive = $null })
    }
    foreach ($hive in @($Hives))
    {
        if ($hive) { $places.Add([pscustomobject]@{ Root = $hive.Root; Hive = $hive }) }
    }

    $isProfileTask = [bool](Get-Variable -Name ProfileOwner -ValueOnly -ErrorAction SilentlyContinue)
    $hasLeftoverCheck = !$isProfileTask -and ($null -ne (Get-Command -Name 'Test-ProfileLeftover' -ErrorAction SilentlyContinue))

    foreach ($place in $places)
    {
        $hive = $place.Hive
        $root = $place.Root
        $mountedHere = $false
        if ($hive -and !$root)
        {
            if (!(Mount-UserHive -Hive $hive)) { continue }
            $root = $hive.Root
            $mountedHere = [bool]$hive.Loaded
        }
        if (!$root) { continue }

        try
        {
            $codes = Get-ProductCodes $hive
            foreach ($path in 'SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall', 'SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall')
            {
                $keys = @()
                try { $keys = @(Get-ChildItem -LiteralPath "$root\$path" -ErrorAction Stop) }
                catch [System.Management.Automation.ItemNotFoundException] { continue }
                catch { $scanProblems.Add('Could not enumerate an Installed apps registry location.'); continue }
                try
                {
                    foreach ($key in $keys)
                    {
                        try
                        {
                            $name = [string]$key.GetValue('DisplayName')
                            if (!$name -or $key.GetValue('SystemComponent') -eq 1 -or $key.GetValue('ParentKeyName')) { continue }
                            $msi = $key.GetValue('WindowsInstaller') -eq 1
                            $publisher = ([string]$key.GetValue('Publisher')).Trim()
                            $matchedByCode = $msi -and $codes.Contains($key.PSChildName)
                            $rule = $null
                            foreach ($candidate in $nameRules)
                            {
                                if ($candidate.Type -and ($candidate.Type -eq 'MSI') -ne $msi) { continue }
                                if ($name -notmatch $candidate.Pattern) { continue }
                                if (!$matchedByCode -and $candidate.Publisher)
                                {
                                    if ($publisher -and $publisher -notmatch $candidate.Publisher) { continue }
                                    if (!$publisher -and !($entryKey -and $key.PSChildName -eq $entryKey) -and !(Test-PublisherEvidence $key $candidate $hive)) { continue }
                                }
                                $rule = $candidate
                                break
                            }
                            if (!$matchedByCode -and !$rule) { continue }

                            $doNotExpand = [bool]$hive
                            [pscustomobject]@{
                                Name = $name
                                Version = [string]$key.GetValue('DisplayVersion')
                                Key = $key.PSPath
                                Code = $key.PSChildName
                                Msi = $msi
                                UninstallString = Get-RegistryStringValue -Key $key -Name 'UninstallString' -DoNotExpand:$doNotExpand
                                QuietUninstallString = Get-RegistryStringValue -Key $key -Name 'QuietUninstallString' -DoNotExpand:$doNotExpand
                                BundleCachePath = Get-RegistryStringValue -Key $key -Name 'BundleCachePath' -DoNotExpand:$doNotExpand
                                InstallLocation = (Get-RegistryStringValue -Key $key -Name 'InstallLocation' -DoNotExpand:$doNotExpand).Trim().Trim('"').TrimEnd('\')
                                Rule = $rule
                                Hive = $hive
                            }
                        }
                        catch { $scanProblems.Add('Could not read an Installed apps entry.') }
                    }
                }
                finally
                {
                    foreach ($key in $keys)
                    {
                        if ($key -is [System.IDisposable]) { try { $key.Dispose() } catch { } }
                    }
                }
            }

            if ($hive -and $hasLeftoverCheck -and $hive.PSObject.Properties['HasLeftovers'])
            {
                $hive.HasLeftovers = [bool](Test-ProfileLeftover $hive)
            }
        }
        finally
        {
            if ($mountedHere)
            {
                Dismount-UserHive -Hives @($hive)
            }
        }
    }
}

function Get-InstalledMsix
{
    $targets = Get-Variable -Name msixPackages -ValueOnly -ErrorAction SilentlyContinue
    if (!$targets -or @($targets).Count -eq 0) { return }

    $provisionedList = $null
    $provisionedFamilies = [System.Collections.Generic.HashSet[string]]::new([System.StringComparer]::OrdinalIgnoreCase)
    try
    {
        $provisionedList = @(Get-AppxProvisionedPackage -Online -ErrorAction Stop)
        foreach ($provItem in $provisionedList)
        {
            # A provisioned bundle has another version and architecture in its name than the copies people get, so
            # only the parts that make up the package family are compared: the name and the publisher's ID.
            $parts = ([string]$provItem.PackageName).Split('_')
            if ($parts.Count -ge 2) { $null = $provisionedFamilies.Add("$($parts[0])_$($parts[-1])") }
        }
    }
    catch
    {
        if ($scope -eq 'All')
        {
            $scanProblems.Add("Could not enumerate provisioned MSIX packages: $($_.Exception.Message)")
        }
    }

    try
    {
        $installed = @(Get-AppxPackage -AllUsers -ErrorAction Stop)
        foreach ($pkg in $installed)
        {
            $matched = $false
            foreach ($pattern in $targets)
            {
                if ($pkg.Name -like $pattern -or $pkg.PackageFamilyName -like $pattern) { $matched = $true; break }
            }
            if (!$matched) { continue }

            if ($scope -eq 'User')
            {
                if ($pkg.PackageFamilyName -and $provisionedFamilies.Contains([string]$pkg.PackageFamilyName)) { continue }
                # A copy that is pending removal has been removed. Windows takes it off its list when that person next signs in.
                foreach ($userInfo in @($pkg.PackageUserInformation))
                {
                    if (!$userInfo) { continue }
                    if ($userInfo.PSObject.Properties['InstallState'] -and ([string]$userInfo.InstallState -match '^(Staged|NotInstalled)$|pending removal')) { continue }
                    $sid = if ($userInfo.UserSecurityId) { [string]$userInfo.UserSecurityId.Sid } else { '' }
                    if ($sid -notmatch '^S-1-(5-21|12-1)(-\d+){4}$') { continue }
                    [pscustomobject]@{
                        Name = [string]$pkg.Name
                        Version = [string]$pkg.Version
                        PackageFullName = [string]$pkg.PackageFullName
                        Kind = 'Appx'
                        Scope = 'User'
                        UserSid = $sid
                    }
                }
            }
            else
            {
                # Windows can still list a package for a while when nobody has it any more.
                if ($pkg.PSObject.Properties['PackageUserInformation'] -and !@($pkg.PackageUserInformation | Where-Object { !$_ -or [string]$_.InstallState -notlike '*pending removal*' }).Count) { continue }
                $userSids = [System.Collections.Generic.List[string]]::new()
                if ($pkg.PSObject.Properties['PackageUserInformation'])
                {
                    foreach ($userInfo in @($pkg.PackageUserInformation))
                    {
                        if (!$userInfo) { continue }
                        if ($userInfo.PSObject.Properties['InstallState'] -and ([string]$userInfo.InstallState -match '^(Staged|NotInstalled)$|pending removal')) { continue }
                        $sid = if ($userInfo.UserSecurityId) { [string]$userInfo.UserSecurityId.Sid } else { '' }
                        if ($sid -match '^S-1-(5-21|12-1)(-\d+){4}$' -and !$userSids.Contains($sid)) { $userSids.Add($sid) }
                    }
                }
                [pscustomobject]@{
                    Name = [string]$pkg.Name
                    Version = [string]$pkg.Version
                    PackageFullName = [string]$pkg.PackageFullName
                    Kind = 'Appx'
                    Scope = 'AllUsers'
                    UserSid = $null
                    UserSids = $userSids.ToArray()
                }
            }
        }
    }
    catch { $scanProblems.Add("Could not enumerate MSIX packages: $($_.Exception.Message)") }

    if ($scope -eq 'All' -and $null -ne $provisionedList)
    {
        foreach ($prov in $provisionedList)
        {
            $matched = $false
            foreach ($pattern in $targets)
            {
                if ($prov.DisplayName -like $pattern -or $prov.PackageName -like $pattern) { $matched = $true; break }
            }
            if (!$matched) { continue }
            [pscustomobject]@{
                Name = [string]$prov.DisplayName
                Version = [string]$prov.Version
                PackageFullName = [string]$prov.PackageName
                Kind = 'Provisioned'
                Scope = 'Machine'
                UserSid = $null
            }
        }
    }
}

function Get-CopyName($Copy)
{
    if ($Copy.Version -and !$Copy.Name.Contains($Copy.Version)) { return "$($Copy.Name) $($Copy.Version)" }
    return $Copy.Name
}

$hives = @(Get-UserHive)
try
{
    $copies = @(Get-InstalledCopy -Hives $hives)
    $msix = @(Get-InstalledMsix)
}
finally { Dismount-UserHive -Hives $hives }

if ($copies.Count -eq 0 -and $msix.Count -eq 0)
{
    if ($scanProblems.Count)
    {
        $incomplete = "Incomplete scan of $appName. $($scanProblems[0])"
        if ($incomplete.Length -gt 2000) { $incomplete = $incomplete.Substring(0, 1997) + '...' }
        Write-Output $incomplete
        exit 2
    }
    Write-Output "No copies of $appName found."
    exit 0
}

$foundItems = [System.Collections.Generic.List[string]]::new()
foreach ($copy in $copies)
{
    $foundItems.Add(('{0} ({1})' -f (Get-CopyName $copy), $(if ($copy.Hive) { 'installed by a user' } else { 'installed for the PC' })))
}
foreach ($pkg in $msix)
{
    $foundItems.Add(('{0} (MSIX)' -f (Get-CopyName $pkg)))
}
$totalFound = $copies.Count + $msix.Count
$found = $foundItems -join '; '
$warning = if ($scanProblems.Count) { 'Some locations could not be checked. ' } else { '' }
$message = "$($warning)Found $totalFound $(if ($totalFound -eq 1) { 'copy' } else { 'copies' }): $found"
if ($message.Length -gt 2000) { $message = $message.Substring(0, 1997) + '...' }
Write-Output $message
exit 1
