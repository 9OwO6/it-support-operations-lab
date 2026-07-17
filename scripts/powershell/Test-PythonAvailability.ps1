<#
.SYNOPSIS
Checks whether common Python commands start a usable interpreter.

.DESCRIPTION
Resolves python, python3, and py, then runs the harmless --version option for
discovered commands. Paths are sanitized before being written. The script does
not install Python or change Windows execution aliases.

.PARAMETER OutputPath
The Markdown file to create.

.PARAMETER Force
Allows replacement of an existing report file.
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

function ConvertTo-SanitizedPath {
    param([string]$Path)

    if ([string]::IsNullOrWhiteSpace($Path)) {
        return '(not found)'
    }

    return ($Path -replace '(?i)^C:\\Users\\[^\\]+\\', '%USERPROFILE%\\')
}

$rows = foreach ($commandName in @('python', 'python3', 'py')) {
    $command = Get-Command -Name $commandName -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($null -eq $command) {
        [pscustomobject]@{
            Name = $commandName
            Found = 'No'
            Path = '(not found)'
            VersionOutput = '(not run)'
            ExitCode = '(not run)'
            Usable = 'No'
        }
        continue
    }

    $capturedOutput = @(& $command.Source --version 2>&1)
    $probeExitCode = $LASTEXITCODE
    $versionText = ($capturedOutput | ForEach-Object { $_.ToString().Trim() } | Where-Object { $_ }) -join ' '
    if ([string]::IsNullOrWhiteSpace($versionText)) {
        $versionText = '(no version output)'
    }

    [pscustomobject]@{
        Name = $commandName
        Found = 'Yes'
        Path = ConvertTo-SanitizedPath -Path $command.Source
        VersionOutput = $versionText.Replace('|', '\|')
        ExitCode = $probeExitCode
        Usable = $(if ($probeExitCode -eq 0 -and $versionText -match 'Python\s+\d') { 'Yes' } else { 'No' })
    }
}

$reportLines = @(
    '# Python Command Availability',
    '',
    ('- Collected at: {0}' -f (Get-Date -Format 'yyyy-MM-dd HH:mm:ss K')),
    '- Probe: command discovery followed by `--version`',
    '- Safety: no installation, repair, alias change, or configuration change performed',
    '',
    '| Command | Found | Sanitized path | Version output | Exit code | Usable runtime |',
    '| --- | --- | --- | --- | --- | --- |'
)

foreach ($row in $rows) {
    $reportLines += '| {0} | {1} | `{2}` | {3} | {4} | {5} |' -f $row.Name, $row.Found, $row.Path, $row.VersionOutput, $row.ExitCode, $row.Usable
}

$reportLines += @(
    '',
    '## Interpretation',
    '',
    'A command is considered usable only when the version probe succeeds and returns a Python version. Command discovery alone is not treated as proof of an installed runtime.',
    '',
    '## Rollback',
    '',
    'No system state was changed. Delete this report if it is no longer needed.'
)

Set-Content -LiteralPath $OutputPath -Value $reportLines -Encoding UTF8
Write-Output "Created sanitized report: $([System.IO.Path]::GetFullPath($OutputPath))"
