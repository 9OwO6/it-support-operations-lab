# Evidence Policy

## Goal

Every portfolio claim must be traceable to work that was actually performed. Repository structure, templates, installed software, and planned activities are not proof of completed practice.

## Status definitions

| Status | Required meaning |
| --- | --- |
| Created | A document, script, template, or lab file exists, but may not have been run. |
| Executed | Commands or scripts were actually run and a dated result is recorded. |
| Human Verified | A person checked the required GUI, screenshot, physical action, or end-user outcome. |
| Not Yet Verified | The activity is planned, blocked, incomplete, or lacks sufficient evidence. |

## Required lab fields

Every completed incident or lab must include:

- Date completed
- Objective or issue summary
- Environment
- Symptoms or starting state
- Reproduction steps
- Diagnostic process
- Commands used
- Root cause or best-supported finding
- Resolution or documented workaround
- Verification
- Escalation criteria
- User communication or handover note
- Evidence paths
- Reflection

## Evidence handling

1. Raw output is treated as private until reviewed.
2. Hostnames, usernames, email addresses, MAC addresses, public IP addresses, serial numbers, account IDs, tokens, and private paths must be removed or generalized before commit.
3. Unsanitized material belongs in `evidence/private/` or `evidence/raw/`, both ignored by Git.
4. Public evidence belongs in `evidence/outputs/` and must be linked from `evidence/EVIDENCE_LOG.md`.
5. A screenshot requires manual privacy review before it can be marked `Human Verified`.
6. AI-generated screenshots, console output, completion dates, or tool results are not acceptable evidence.

## Claim restrictions

- Lab practice must not be described as employment experience.
- No invented user counts, ticket counts, response times, resolution rates, SLA results, or business impact.
- Installed software may be described only as installed until an actual task is run and verified.
- A workaround must not be presented as a permanent fix.
- Example handover text must be labeled as lab communication.
