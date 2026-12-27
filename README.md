# Nutanix Phoenix Doomsday Backup

A documentation-led project for preparing, protecting, and validating Nutanix Phoenix recovery media. The goal is to make recovery media available outside the primary datacentre and to define a repeatable process for retrieving and validating it.

> **Implementation status:** This repository contains planning documentation, operational checklists, a media manifest template, and a local SHA-256 verification helper. It does not claim that a Phoenix ISO has been generated, uploaded to external storage, boot-tested, or used for a recovery.

## Project goals
- Document the supported Phoenix media preparation workflow.
- Describe two possible build approaches: an existing suitable Nutanix CVM with Foundation tooling, or a temporary Foundation VM/appliance.
- Track source packages, AOS release, hypervisor variant, hardware compatibility, checksums, and retention location.
- Define independent external retention and retrieval checks.
- Separate file-integrity checks from boot and recovery validation.

## Repository guide
- [Architecture](docs/architecture.md)
- [Implementation runbook](docs/implementation-runbook.md)
- [Manager overview](docs/manager-overview.md)
- [Execution checklist](checklists/execution-checklist.md)
- [Media manifest template](templates/media-manifest.csv)
- [ISO verification script](scripts/verify_phoenix_iso.sh)

## Important safety notes
- Use the current authenticated Nutanix KB 3523, documentation for the applicable Foundation release, the Nutanix Compatibility Matrix, and approved OEM procedures.
- Confirm the exact AOS release, hypervisor, server model, firmware, and Foundation version before building media.
- Phoenix generation flags and package requirements vary by release. Examples in this repository are illustrative only; do not copy them as universal commands.
- Do not run process-kill commands or stop Foundation services blindly. Do not perform destructive Phoenix/installation actions on production systems.
- Actions such as **Install CVM** can be destructive. Use an approved change, supported procedure, and Nutanix Support guidance where required.
- Phoenix media is not a complete disaster-recovery strategy. It does not replace VM/application backups, cluster configuration backups, network documentation, or encryption-key recovery.

## Validation levels
1. **File validation:** existence, readable file, size, and SHA-256.
2. **External-copy retrieval:** retrieve the retained copy and compare its checksum.
3. **Boot validation:** boot on compatible, approved hardware.
4. **Recovery validation:** execute an approved recovery workflow on representative hardware.

A matching checksum proves file integrity relative to the recorded source; it does not prove that media boots or that a recovery will succeed.

## Example environment notes
AOS values such as 7.3.1.6 (ESXi) and 7.3.1.9 (AHV) were noted from supplied project material/screenshots. Treat them as examples requiring confirmation, not as verified installed versions or compatibility statements.

## Status and evidence
Record actual versions, commands, outputs, approvals, storage locations, test dates, and outcomes in the manifest and change records. Do not place credentials, private keys, customer data, or sensitive production inventories in this public repository.

## Portfolio presentation

- **[Open the project portfolio page](docs/index.html)** — project overview, recovery-media architecture, technology highlights, validation model, and safety boundaries.
- **[Architecture diagram source](docs/architecture-diagram.mmd)** — editable Mermaid architecture diagram.
