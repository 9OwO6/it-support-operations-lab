<#
.SYNOPSIS
Creates a privacy-conscious Windows support baseline report.

.DESCRIPTION
Collects read-only operating-system, PowerShell, privilege, system-drive, and
support-tool information. The script omits hostnames, usernames, addresses,
serial numbers, and environment-variable values. It changes no system setting.

.PARAMETER OutputPath
The Markdown file to create.

.PARAMETER Force
Allows replacement of an existing report file. No system configuration is
modified; only the requested report file can be replaced.

.EXAMPLE
.\Collect-SystemInfo.ps1 -OutputPath .\evidence\outputs\system-baseline.md
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [ValidateNotNullOrEmpty()]
    [string]$OutputPath,

    [switch]$Force
)

Set-StrictMode -Version 2.0
$ErrorActionPreference = 'Stop'

$resolvedParent = Split-Path -Parent ([System.IO.Path]::GetFullPath($OutputPath))
if (-not (Test-Path -LiteralPath $resolvedParent -PathType Container)) {
    throw "Output directory does not exist: $resolvedParent"
}

if ((Test-Path -LiteralPath $OutputPath) -and -not $Force) {
    throw "Output file already exists. Use -Force only after reviewing the existing report."
}

$os = Get-CimInstance -ClassName Win32_OperatingSystem
$windowsPrincipal = New-Object Security.Principal.WindowsPrincipal(
    [Security.Principal.WindowsIdentity]::GetCurrent()
)
$isAdmin = $windowsPrincipal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)

$systemDriveLetter = $env:SystemDrive.TrimEnd(':')
$systemVolume = Get-Volume -DriveLetter $systemDriveLetter -ErrorAction SilentlyContinue

$toolNames = @(
    'ping',
    'ipconfig',
    'tracert',
    'nslookup',
    'Test-NetConnection',
    'Resolve-DnsName',
    'Get-WinEvent',
    'Get-Service',
    'Get-Process',
    'Get-Acl',
    'icacls'
)

$toolRows = foreach ($toolName in $toolNames) {
    $command = Get-Command -Name $toolName -ErrorAction SilentlyContinue | Select-Object -First 1
    '| {0} | {1} |' -f $toolName, $(if ($null -ne $command) { 'Available' } else { 'Not found' })
}

$reportLines = @(
    '# Sanitized Windows System Baseline',
    '',
    ('- Collected at: {0}' -f (Get-Date -Format 'yyyy-MM-dd HH:mm:ss K')),
    '- Collection mode: read-only system inspection',
    '- Privacy: hostname, username, IP/MAC addresses, serial numbers, and unique identifiers omitted',
    '',
    '## Operating system',
    '',
    '| Field | Value |',
    '| --- | --- |',
    ('| Caption | {0} |' -f $os.Caption),
    ('| Version | {0} |' -f $os.Version),
    ('| Build | {0} |' -f $os.BuildNumber),
    ('| Architecture | {0} |' -f $os.OSArchitecture),
    '',
    '## PowerShell session',
    '',
    '| Field | Value |',
    '| --- | --- |',
    ('| PowerShell version | {0} |' -f $PSVersionTable.PSVersion.ToString()),
    ('| PowerShell edition | {0} |' -f $PSVersionTable.PSEdition),
    ('| Administrator | {0} |' -f $isAdmin),
    '',
    '## System volume',
    ''
)

if ($null -ne $systemVolume) {
    $reportLines += @(
        '| Field | Value |',
        '| --- | --- |',
        '| Drive | System drive |',
        ('| File system | {0} |' -f $systemVolume.FileSystem),
        ('| Health | {0} |' -f $systemVolume.HealthStatus),
        ('| Size (GB) | {0:N1} |' -f ($systemVolume.Size / 1GB)),
        ('| Free (GB) | {0:N1} |' -f ($systemVolume.SizeRemaining / 1GB))
    )
} else {
    $reportLines += 'System-volume information was unavailable in this session.'
}

$reportLines += @(
    '',
    '## Support tool availability',
    '',
    '| Command | Status |',
    '| --- | --- |'
)
$reportLines += $toolRows
$reportLines += @(
    '',
    '## Safety and interpretation',
    '',
    '- This report proves only that the collection command ran and the listed tools were discoverable.',
    '- It does not prove that every tool has been used in a completed troubleshooting case.',
    '- No system configuration was changed.',
    '- No GUI or screenshot was human-verified by this script.'
)

Set-Content -LiteralPath $OutputPath -Value $reportLines -Encoding UTF8
Write-Output "Created sanitized report: $([System.IO.Path]::GetFullPath($OutputPath))"
