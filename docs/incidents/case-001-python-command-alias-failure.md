# CASE-001 — Python command is discoverable but cannot start a Python runtime

## Record metadata

- Date started: 2026-07-17
- Date completed: 2026-07-17
- Case type: Controlled personal lab
- Status: Executed; workaround verified; no GUI verification performed

## Issue Summary

During the Phase 1 environment check, PowerShell could locate `python` and `python3`, but neither command could start a Python runtime. The goal was to determine whether Python was genuinely available before choosing an automation language.

## Environment

- Windows 11 Home, 64-bit, build 26200
- Windows PowerShell 5.1
- Standard user / non-administrator session
- Commands resolved under the current user's Microsoft WindowsApps directory
- Private username and full user-specific path are omitted from public evidence

## Symptoms

- `Get-Command python` and `Get-Command python3` returned command paths.
- Running either command with `--version` produced no Python version.
- Both commands returned exit code `9009`.
- The Python launcher command `py` was not found.

Expected behavior: a usable Python installation should return an interpreter version and a successful exit code.

## Reproduction Steps

1. Open Windows PowerShell 5.1 in a standard-user session.
2. Resolve `python`, `python3`, and `py` with `Get-Command`.
3. Run each discovered command with `--version`.
4. Record the output and exit code.

## Diagnostic Process

1. Command discovery showed `python.exe` and `python3.exe` in the Microsoft WindowsApps location.
2. `py` was not discoverable.
3. Direct `--version` probes returned exit code `9009`, so command discovery alone was not treated as proof of a working interpreter.
4. The paths and failure pattern supported the conclusion that the discovered files were Windows execution aliases rather than a usable Python runtime in this session.

Commands were executed through [`Test-PythonAvailability.ps1`](../../scripts/powershell/Test-PythonAvailability.ps1).

## Root Cause

The commands resolved to Microsoft Store execution aliases, but no usable Python runtime or Python launcher was available through the current command path. The evidence supports an unavailable runtime; no registry or system-setting change was performed to investigate further.

## Resolution

**Verified workaround:** Phase 1 automation was implemented in the already available Windows PowerShell 5.1 instead of depending on Python.

Python was not installed and the aliases were not changed. A permanent Python setup is deferred until a later phase explicitly requires it and the installation is approved.

## Verification

- The Python availability report reproduced the failed commands and exit codes.
- The Phase 1 system-information script ran successfully in Windows PowerShell 5.1 without Python.
- This verifies the workaround for Phase 1; it does not verify that Python itself was fixed.
- No GUI verification was required or performed.

## Escalation Criteria

Escalate or request installation approval if a future task specifically requires Python, if organizational software policy controls runtime installation, or if Store aliases conflict with an approved Python installation. Include the command paths, exit codes, operating-system version, and required Python workload.

## User Communication / Handover Note

**Lab communication example:**

> The `python` command currently points to a Windows execution alias and does not start an installed interpreter. Phase 1 can proceed safely with Windows PowerShell 5.1. Python has not been installed or repaired; request installation approval if a later task requires it.

This text is a lab handover example, not real customer correspondence.

## Evidence

- Python probe: [`evidence/outputs/python-availability-2026-07-17.md`](../../evidence/outputs/python-availability-2026-07-17.md)
- PowerShell baseline run: [`evidence/outputs/system-baseline-2026-07-17.md`](../../evidence/outputs/system-baseline-2026-07-17.md)
- Related change: `CHG-001`
- Screenshot: none; not required for this command-line case

## Reflection

Finding a command is not the same as verifying a usable application. Future environment checks should pair command discovery with a harmless version probe and record the exit code. The workaround keeps Phase 1 minimal and avoids installing a runtime before it is needed.
