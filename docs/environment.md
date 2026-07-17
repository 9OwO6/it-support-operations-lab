# Environment Record

## Observation metadata

- Observation date: 2026-07-17
- Collection type: read-only local inspection
- Session privilege: standard user / non-administrator
- Human GUI verification: not performed
- Privacy note: hostname, username, MAC addresses, public IP addresses, serial numbers, and unique device identifiers are intentionally omitted.

## Confirmed operating environment

| Component | Observed state | Evidence status |
| --- | --- | --- |
| Operating system | Windows 11 Home, 64-bit, version 10.0.26200, build 26200 | Executed |
| Windows PowerShell | 5.1.26100.8875, Desktop edition | Executed |
| PowerShell 7 (`pwsh`) | Command not found | Executed |
| Current privilege | Non-administrator | Executed |
| Git | 2.51.2.windows.1 | Executed |
| Python | Store execution aliases found; `python` and `python3` returned exit code 9009 | Executed |
| General-purpose WSL distribution | None detected | Executed |
| Docker Desktop | 4.81.0 installed; CLI 29.6.1 available; daemon unavailable during inspection | Executed |
| Cisco Packet Tracer | 9.0.0 installed; executable version 9.0.0.0810 detected | Created / not run |
| VirtualBox / VMware vmrun / QEMU | Commands not found | Executed |
| E: storage | NTFS, healthy, approximately 500 GB total and 446 GB free at observation time | Executed |

## Confirmed Windows support tools

The following commands were found: `ping`, `ipconfig`, `tracert`, `nslookup`, `pathping`, `netstat`, `route`, `arp`, `pktmon`, `Test-NetConnection`, `Resolve-DnsName`, `Get-NetIPConfiguration`, `Get-DnsClientServerAddress`, `Get-WinEvent`, `Get-Process`, `Get-Service`, `Get-LocalUser`, `Get-LocalGroup`, `Get-Acl`, `icacls`, `Get-Volume`, `eventvwr`, `msinfo32`, `systeminfo`, `ssh`, and `scp`.

Minimum commands actually run during inspection included `ipconfig`, `nslookup localhost`, and `Test-NetConnection 127.0.0.1`.

## Virtualization caution

Windows reported a hypervisor as present, while several firmware virtualization capability fields returned contradictory negative values. Those fields are not treated as proof of BIOS configuration. No BIOS screen or virtual-machine workload was manually verified.

WSL currently lists only the stopped `docker-desktop` distribution. It is not treated as a completed general-purpose Linux lab.

## Not yet verified

- Linux user and permission administration
- Virtual-machine creation and operation
- Packet Tracer topology creation and validation
- Docker container execution
- Active Directory or OpenLDAP
- Administrator-level Windows support procedures
- Any screenshot-based evidence
