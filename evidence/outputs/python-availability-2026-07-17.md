# Python Command Availability

- Collected at: 2026-07-17 11:50:16 -07:00
- Probe: command discovery followed by `--version`
- Safety: no installation, repair, alias change, or configuration change performed

| Command | Found | Sanitized path | Version output | Exit code | Usable runtime |
| --- | --- | --- | --- | --- | --- |
| python | Yes | `%USERPROFILE%\\AppData\Local\Microsoft\WindowsApps\python.exe` | (no version output) | 9009 | No |
| python3 | Yes | `%USERPROFILE%\\AppData\Local\Microsoft\WindowsApps\python3.exe` | (no version output) | 9009 | No |
| py | No | `(not found)` | (not run) | (not run) | No |

## Interpretation

A command is considered usable only when the version probe succeeds and returns a Python version. Command discovery alone is not treated as proof of an installed runtime.

## Rollback

No system state was changed. Delete this report if it is no longer needed.
