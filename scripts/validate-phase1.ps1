<#
.SYNOPSIS
Runs read-only structural, syntax, evidence, and privacy checks for Phase 1.
#>
[CmdletBinding()]
param()

Set-StrictMode -Version 2.0
$ErrorActionPreference = 'Stop'

$repoRoot = Split-Path -Parent $PSScriptRoot
$failures = New-Object System.Collections.Generic.List[string]
$passes = New-Object System.Collections.Generic.List[string]

function Add-CheckResult {
    param(
        [string]$Name,
        [bool]$Passed,
        [string]$FailureMessage
    )

    if ($Passed) {
        $passes.Add($Name)
    } else {
        $failures.Add($FailureMessage)
    }
}

$requiredFiles = @(
    'README.md',
    'docs/lab-plan.md',
    'docs/environment.md',
    'docs/evidence-policy.md',
    'docs/phase-1-verification.md',
    'docs/change-log.md',
    'docs/asset-inventory.md',
    'docs/incidents/README.md',
    'docs/incidents/templates/incident-template.md',
    'docs/incidents/case-001-python-command-alias-failure.md',
    'docs/knowledge-base/README.md',
    'docs/knowledge-base/templates/knowledge-base-template.md',
    'evidence/EVIDENCE_LOG.md',
    'evidence/outputs/system-baseline-2026-07-17.md',
    'evidence/outputs/python-availability-2026-07-17.md',
    'scripts/README.md',
    'scripts/powershell/Collect-SystemInfo.ps1',
    'scripts/powershell/Test-PythonAvailability.ps1',
    'screenshots/README.md',
    'resume/verified-proof-points.md'
)

foreach ($relativePath in $requiredFiles) {
    $exists = Test-Path -LiteralPath (Join-Path $repoRoot $relativePath) -PathType Leaf
    Add-CheckResult -Name "Required file: $relativePath" -Passed $exists -FailureMessage "Missing required file: $relativePath"
}

$parserErrors = @()
$null = [System.Management.Automation.Language.Parser]::ParseFile(
    (Join-Path $repoRoot 'scripts/powershell/Collect-SystemInfo.ps1'),
    [ref]$null,
    [ref]$parserErrors
)
Add-CheckResult -Name 'Collect-SystemInfo.ps1 syntax' -Passed ($parserErrors.Count -eq 0) -FailureMessage "PowerShell syntax error in Collect-SystemInfo.ps1: $($parserErrors -join '; ')"

$parserErrors = @()
$null = [System.Management.Automation.Language.Parser]::ParseFile(
    (Join-Path $repoRoot 'scripts/powershell/Test-PythonAvailability.ps1'),
    [ref]$null,
    [ref]$parserErrors
)
Add-CheckResult -Name 'Test-PythonAvailability.ps1 syntax' -Passed ($parserErrors.Count -eq 0) -FailureMessage "PowerShell syntax error in Test-PythonAvailability.ps1: $($parserErrors -join '; ')"

$caseContent = Get-Content -LiteralPath (Join-Path $repoRoot 'docs/incidents/case-001-python-command-alias-failure.md') -Raw
foreach ($heading in @('Issue Summary', 'Environment', 'Symptoms', 'Reproduction Steps', 'Diagnostic Process', 'Root Cause', 'Resolution', 'Verification', 'Escalation Criteria', 'User Communication / Handover Note', 'Evidence', 'Reflection')) {
    Add-CheckResult -Name "CASE-001 heading: $heading" -Passed ($caseContent -match [regex]::Escape("## $heading")) -FailureMessage "CASE-001 missing heading: $heading"
}

$resumeContent = Get-Content -LiteralPath (Join-Path $repoRoot 'resume/verified-proof-points.md') -Raw
foreach ($heading in @('IT Support Resume Evidence', 'Help Desk Evidence', 'Application Support Evidence', 'Technical Skills Actually Practiced', 'Items Not Yet Verified')) {
    Add-CheckResult -Name "Resume heading: $heading" -Passed ($resumeContent -match [regex]::Escape("## $heading")) -FailureMessage "Resume proof points missing heading: $heading"
}

$baselineContent = Get-Content -LiteralPath (Join-Path $repoRoot 'evidence/outputs/system-baseline-2026-07-17.md') -Raw
foreach ($heading in @('Operating system', 'PowerShell session', 'System volume', 'Support tool availability', 'Safety and interpretation')) {
    Add-CheckResult -Name "System baseline heading: $heading" -Passed ($baselineContent -match [regex]::Escape("## $heading")) -FailureMessage "System baseline missing heading: $heading"
}

$pythonReportContent = Get-Content -LiteralPath (Join-Path $repoRoot 'evidence/outputs/python-availability-2026-07-17.md') -Raw
foreach ($requiredText in @('| Command | Found | Sanitized path | Version output | Exit code | Usable runtime |', '## Interpretation', '## Rollback')) {
    Add-CheckResult -Name "Python report content: $requiredText" -Passed ($pythonReportContent -match [regex]::Escape($requiredText)) -FailureMessage "Python availability report missing content: $requiredText"
}

$publicTextFiles = Get-ChildItem -LiteralPath $repoRoot -Recurse -File | Where-Object {
    $_.Extension -in @('.md', '.txt', '.ps1') -and
    $_.FullName -notmatch '[\\/]\.git[\\/]' -and
    $_.FullName -notmatch '[\\/]evidence[\\/](private|raw)[\\/]'
}

$sensitiveValues = @($env:USERNAME, $env:COMPUTERNAME) | Where-Object { -not [string]::IsNullOrWhiteSpace($_) }
foreach ($sensitiveValue in $sensitiveValues) {
    $matches = $publicTextFiles | Select-String -SimpleMatch -Pattern $sensitiveValue -ErrorAction SilentlyContinue
    Add-CheckResult -Name "Privacy scan for current identifier" -Passed ($null -eq $matches) -FailureMessage "Current host/user identifier found in public text: $sensitiveValue"
}

Write-Output "Phase 1 validation passes: $($passes.Count)"
foreach ($pass in $passes) {
    Write-Output "PASS: $pass"
}

if ($failures.Count -gt 0) {
    Write-Output "Phase 1 validation failures: $($failures.Count)"
    foreach ($failure in $failures) {
        Write-Error $failure
    }
    exit 1
}

Write-Output 'Phase 1 structural, syntax, evidence, and privacy checks passed.'
exit 0
