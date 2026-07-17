# Support Automation

Phase 1 automation is written for the already available Windows PowerShell 5.1. No Python runtime is required.

## Safety model

- Scripts do not change users, groups, permissions, services, registry settings, firewall rules, network configuration, or operating-system features.
- Collection scripts write only to the report path explicitly supplied with `-OutputPath`.
- Existing reports are not overwritten unless `-Force` is provided.
- Reports omit hostnames, usernames, MAC addresses, IP addresses, serial numbers, and environment-variable values.
- Review every generated report before committing it.

## Scripts

### Collect-SystemInfo.ps1

Collects a sanitized operating-system, PowerShell, privilege, system-drive, and support-tool baseline.

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\scripts\powershell\Collect-SystemInfo.ps1 `
  -OutputPath .\evidence\outputs\system-baseline-2026-07-17.md
```

Expected result: a Markdown report is written to the requested path. The script does not modify system configuration. No rollback is required; delete the report if it is not needed.

### Test-PythonAvailability.ps1

Checks whether `python`, `python3`, and `py` are discoverable and whether a harmless `--version` probe succeeds.

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\scripts\powershell\Test-PythonAvailability.ps1 `
  -OutputPath .\evidence\outputs\python-availability-2026-07-17.md
```

Expected result: a Markdown report records sanitized command paths, version output, and exit codes. The script does not install or repair Python.

### validate-phase1.ps1

Validates required files, parses PowerShell scripts, checks evidence/report links, and scans public text for the current username or hostname.

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\scripts\validate-phase1.ps1
```

This validator is read-only and returns a non-zero exit code if a check fails.

## Example output

Actual Phase 1 outputs are stored under [`evidence/outputs`](../evidence/outputs/) and indexed in [`EVIDENCE_LOG.md`](../evidence/EVIDENCE_LOG.md). They are execution evidence, not fabricated examples.
