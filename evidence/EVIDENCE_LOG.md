# Evidence Log

This index records what each artifact proves and what it does not prove. Public evidence has been reviewed for common local identifiers, but screenshot evidence still requires manual review by the repository owner.

| Evidence ID | Date | Activity | Artifact | Status | What it proves | Limits |
| --- | --- | --- | --- | --- | --- | --- |
| EV-001 | 2026-07-17 | Sanitized Windows baseline collection | [system-baseline-2026-07-17.md](outputs/system-baseline-2026-07-17.md) | Executed | The PowerShell 5.1 collection script ran and recorded a sanitized baseline | Does not prove every listed tool was used in a case; no GUI verification |
| EV-002 | 2026-07-17 | Python command availability probe | [python-availability-2026-07-17.md](outputs/python-availability-2026-07-17.md) | Executed | Common Python commands were resolved and harmless version probes were run | Proves runtime availability only at the observation time; does not repair Python |
| EV-003 | 2026-07-17 | Python alias failure support case | [CASE-001](../docs/incidents/case-001-python-command-alias-failure.md) | Executed; workaround verified | Documents reproduction, diagnosis, supported root cause, workaround, verification, escalation, and handover | Lab case, not a real customer ticket; Python itself remains unavailable |
| EV-004 | 2026-07-17 | Phase 1 repository validation | `scripts/validate-phase1.ps1` console result | Executed after artifacts were generated | Required files, script parsing, case fields, resume sections, and basic identifier scan passed | Console-only validation; no screenshot or external auditor |

## Evidence status reminders

- `Created` means the artifact exists.
- `Executed` requires actual command or script execution.
- `Human Verified` requires a relevant manual check.
- `Not Yet Verified` must remain visible until the work and evidence exist.
