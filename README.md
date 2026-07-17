# IT Support Operations Lab

IT Support Operations Lab is a public, evidence-first personal practice repository for IT Support, Help Desk, Junior IT Analyst, and Technical Support skills.

This repository documents lab work, not employment history. Cases are controlled exercises performed on systems owned or authorized by the repository owner. It does not claim real customers, production impact, service-level performance, ticket volume, or commercial outcomes.

## Current status

**Phase 1 — Evidence-first foundation: complete (2026-07-17)**

| Area | Status | Meaning |
| --- | --- | --- |
| Repository structure | Created | Phase 1 files and templates exist locally. |
| Windows environment baseline | Executed | Read-only commands were run on the local Windows lab host. |
| PowerShell support automation | Executed | Phase 1 scripts were run in Windows PowerShell 5.1. |
| Windows lab case | Executed | Case 001 is based on an observed local Python command failure. |
| Linux lab | Not yet verified | No general-purpose Linux distribution is currently available. |
| Packet Tracer lab | Not yet verified | Installation was detected, but no topology has been run or verified. |
| Docker lab | Not yet verified | Docker CLI exists, but the daemon was not running during inspection. |
| Active Directory / OpenLDAP | Not yet verified | No completed lab evidence exists. |

See the [Phase 1 verification report](docs/phase-1-verification.md) for acceptance results and the separation between created, executed, human-verified, and pending work.

## What recruiters can review

- [Lab plan](docs/lab-plan.md)
- [Phase 1 verification](docs/phase-1-verification.md)
- [Environment record](docs/environment.md)
- [Help Desk Casebook](docs/incidents/README.md)
- [Knowledge Base](docs/knowledge-base/README.md)
- [Evidence Log](evidence/EVIDENCE_LOG.md)
- [Support automation](scripts/README.md)
- [Verified resume proof points](resume/verified-proof-points.md)

## Evidence rules

Every completed lab record must include a date, objective, environment, steps, commands, evidence location, result, verification, and reflection. A file being created does not mean the activity was executed or human-verified. See [Evidence Policy](docs/evidence-policy.md).

## Safety boundaries

- Scripts are read-only with respect to system configuration by default.
- Phase 1 scripts may write only to an explicitly requested report path.
- Private identifiers and unsanitized output belong under ignored directories such as `evidence/private/`.
- No account, permission, service, registry, firewall, DNS, DHCP, route, or operating-system setting is changed without an approved lab procedure and rollback plan.
- Screenshots are not considered verified until manually reviewed for privacy and accuracy.

## Repository status language

- **Created:** the artifact exists.
- **Executed:** commands or scripts were actually run and their results were recorded.
- **Human Verified:** a person checked the relevant UI, physical device, screenshot, or user-facing outcome.
- **Not Yet Verified:** the activity has not been completed or lacks sufficient evidence.

## License

No open-source license has been selected yet. The repository owner must make that decision before public reuse terms are stated.
