#Requires -Modules @{ ModuleName = 'Microsoft.Graph.Authentication'; ModuleVersion = '2.34.0' }
<#
.SYNOPSIS
Adds the remediation "Remove Dell Display and Peripheral Manager" to Microsoft Intune.

.DESCRIPTION
Uploads Detect.ps1 and Remediate.ps1 as a script package that runs as System in 64-bit PowerShell. With
-UpdateScriptId it replaces the scripts of that remediation instead, which keeps its assignments. A new remediation
isn't assigned to anyone: assign it in the Intune admin center under Devices > Scripts and remediations.
Run it and sign in as an Intune administrator in the Windows sign-in window. It needs no app registration or tenant ID.
It signs in with Microsoft Graph Command Line Tools and asks for this delegated permission:
DeviceManagementScripts.ReadWrite.All.
If the tenant hasn't allowed that yet, an administrator who can grant consent approves it at sign-in.
Requires the Microsoft.Graph.Authentication module 2.34.0 or later (Install-Module -Name Microsoft.Graph.Authentication).

.PARAMETER UpdateScriptId
The ID of the remediation published before. Packwright passes the last one it published from this project.
Separate several IDs with commas: only the one in the tenant you sign in to is updated.

.PARAMETER ResultPath
Where to write what was published, for Packwright. By default Publish-Result.json next to this script.

.EXAMPLE
.\Publish-Remediation.ps1

.EXAMPLE
.\Publish-Remediation.ps1 -UpdateScriptId '00000000-0000-0000-0000-000000000000'
#>

[CmdletBinding()]
param (
    [System.String]$UpdateScriptId,
    [System.String]$ResultPath = (Join-Path -Path $PSScriptRoot -ChildPath 'Publish-Result.json')
)

$ErrorActionPreference = 'Stop'

# What was published, for Packwright.
$warnings = [System.Collections.Generic.List[System.String]]::new()
$result = [ordered]@{
    tenantId = $null
    scriptId = $null
    displayName = 'Remove Dell Display and Peripheral Manager'
    updated = $false
    published = $null
    warnings = $warnings
    error = $null
}

# Writes what was published, or why publishing stopped, to the result file.
function Write-PublishResult
{
    if (!$ResultPath)
    {
        return
    }

    $result.published = [System.DateTime]::UtcNow.ToString('o')
    $result.warnings = [System.String[]]$warnings.ToArray()
    try
    {
        $resolvedPath = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($ResultPath)
        $parentDir = Split-Path -Path $resolvedPath -Parent
        if ($parentDir -and !(Test-Path -LiteralPath $parentDir -PathType Container))
        {
            $null = New-Item -Path $parentDir -ItemType Directory -Force
        }
        [System.IO.File]::WriteAllText($resolvedPath, (ConvertTo-Json -InputObject $result -Depth 5), [System.Text.UTF8Encoding]::new($false))
    }
    catch
    {
        Write-Warning "Couldn't write the result to ${ResultPath}: $($_.Exception.Message)"
    }
}

function Add-PublishWarning([System.String]$Message)
{
    Write-Warning $Message
    $warnings.Add($Message)
}

function Format-PublishError($ErrorRecord)
{
    $detail = if ($ErrorRecord.ErrorDetails -and $ErrorRecord.ErrorDetails.Message) { [System.String]$ErrorRecord.ErrorDetails.Message } else { '' }
    $message = [System.String]$ErrorRecord.Exception.Message
    if ($detail -and $detail -ne $message -and !$message.Contains($detail)) { return "$message $detail".Trim() }
    return $message
}

function Test-GraphNotFoundError($ErrorRecord)
{
    $ex = $ErrorRecord.Exception
    while ($ex)
    {
        if ($ex.PSObject.Properties['ResponseStatusCode'] -and $null -ne $ex.ResponseStatusCode)
        {
            $code = [int]$ex.ResponseStatusCode
            if ($code -gt 0) { return ($code -eq 404) }
        }
        if ($ex.PSObject.Properties['Response'] -and $ex.Response -and $ex.Response.PSObject.Properties['StatusCode'] -and $null -ne $ex.Response.StatusCode)
        {
            $code = [int]$ex.Response.StatusCode
            if ($code -gt 0) { return ($code -eq 404) }
        }
        $ex = $ex.InnerException
    }
    $detail = if ($ErrorRecord.ErrorDetails -and $ErrorRecord.ErrorDetails.Message) { [System.String]$ErrorRecord.ErrorDetails.Message } else { '' }
    $msg = [System.String]$ErrorRecord.Exception.Message
    if ("$msg`n$detail" -match '(?i)(?:\bHTTP\s*404\b|\b404\s*(?:\(|Not\s*Found)|\b(?:ResourceNotFound|Request_ResourceNotFound)\b|"code"\s*:\s*"NotFound"|\bNotFound\s*:|\bResource\s+not\s+found\b)') { return $true }
    return $false
}

# An error that stops publishing still reaches the result file.
trap
{
    $result.error = Format-PublishError $_
    Write-PublishResult
    break
}

Connect-MgGraph -Scopes 'DeviceManagementScripts.ReadWrite.All' -ContextScope Process -NoWelcome
Write-Host "Signed in as $((Get-MgContext).Account) (tenant $((Get-MgContext).TenantId))."
$mgContext = Get-MgContext
if (!$mgContext -or !$mgContext.TenantId) { throw 'Not signed in to Microsoft Graph.' }
$result.tenantId = [System.String]$mgContext.TenantId

function Get-ScriptContent([System.String]$FileName)
{
    $path = Join-Path -Path $PSScriptRoot -ChildPath $FileName
    $bytes = [System.IO.File]::ReadAllBytes($path)
    if ($bytes.Length -eq 0) { throw "$FileName is empty." }
    if ($bytes.Length -gt 204800)
    {
        throw "$FileName is $($bytes.Length) bytes, which exceeds Intune's 200 KB (204800-byte) remediation script limit."
    }
    [System.Convert]::ToBase64String($bytes)
}

$scriptPackage = @{
    '@odata.type' = '#microsoft.graph.deviceHealthScript'
    displayName = 'Remove Dell Display and Peripheral Manager'
    description = 'Silently uninstalls all matching versions of Dell Display and Peripheral Manager from user profiles and the whole PC, including copies installed by Intune.'
    publisher = 'Packwright'
    runAsAccount = 'system'
    runAs32Bit = $false
    enforceSignatureCheck = $false
    detectionScriptContent = Get-ScriptContent 'Detect.ps1'
    remediationScriptContent = Get-ScriptContent 'Remediate.ps1'
}

$scripts = 'https://graph.microsoft.com/beta/deviceManagement/deviceHealthScripts'

# The remediation published before, if it's in this tenant.
$candidates = @($UpdateScriptId -split '[,;\s]+' | Where-Object { $_ -match '^[0-9a-fA-F]{8}(-[0-9a-fA-F]{4}){3}-[0-9a-fA-F]{12}$' })
$existing = $null
foreach ($candidate in $candidates)
{
    try
    {
        $existing = Invoke-MgGraphRequest -Method GET -Uri "$scripts/$candidate"
        break
    }
    catch
    {
        if (Test-GraphNotFoundError $_)
        {
            # Not in this tenant, or deleted.
            $existing = $null
            continue
        }
        throw
    }
}

if ($candidates.Count -gt 0 -and !$existing)
{
    Add-PublishWarning "The remediation published before isn't in this tenant any more, so a new one is added."
}

if ($existing)
{
    $null = Invoke-MgGraphRequest -Method PATCH -Uri "$scripts/$($existing.id)" -Body (ConvertTo-Json -InputObject $scriptPackage -Depth 5 -Compress) -ContentType 'application/json; charset=utf-8'
    $result.scriptId = $existing.id
    $result.updated = $true
    Write-PublishResult
    Write-Host "Updated '$($scriptPackage.displayName)' with ID $($existing.id). It keeps its assignments, so devices run the new scripts at their next check."
}
else
{
    $created = Invoke-MgGraphRequest -Method POST -Uri $scripts -Body (ConvertTo-Json -InputObject $scriptPackage -Depth 5 -Compress) -ContentType 'application/json; charset=utf-8'
    $result.scriptId = $created.id
    Write-PublishResult
    Write-Host "Created '$($created.displayName)' with ID $($created.id). Assign it under Devices > Scripts and remediations."
}
