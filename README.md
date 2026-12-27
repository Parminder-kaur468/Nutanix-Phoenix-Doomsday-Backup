# Nutanix Phoenix Doomsday Backup and Recovery Media

> **Project status:** Architecture/runbook documentation, operational checklists, a media manifest template, and a SHA-256 helper are present. ISO generation, external upload, boot testing, and recovery execution have not been verified.

## Table of Contents
- [Project Overview](#project-overview)
- [Architecture Overview](#architecture-overview)
- [Prerequisites](#prerequisites)
- [Build Environment Preparation](#build-environment-preparation)
- [Source Package Staging](#source-package-staging)
- [Phoenix ISO Generation](#phoenix-iso-generation)
- [File Integrity Validation](#file-integrity-validation)
- [External Backup and Retention](#external-backup-and-retention)
- [Retrieval, Boot and Recovery Testing](#retrieval-boot-and-recovery-testing)
- [Security Best Practices](#security-best-practices)
- [Troubleshooting](#troubleshooting)
- [Repository Contents](#repository-contents)
- [Validation Status](#validation-status)
- [Contributing](#contributing)

## Project Overview
Define a repeatable process to prepare Nutanix Phoenix recovery media, retain it outside the primary datacentre, and verify that the retained copy can be retrieved. The process separates file integrity from bootability and successful recovery.

Key features: CVM or temporary Foundation build options, release/hypervisor-specific package tracking, checksum verification, external retention, and boot/recovery test planning.

## Architecture Overview
~~~mermaid
flowchart TD
 AOS[AOS Package] --> BUILD[Approved Foundation Build Environment]
 HYP[AHV or ESXi Package] --> BUILD
 FND[Foundation Tooling] --> BUILD
 BUILD --> ISO[Phoenix Recovery ISO]
 ISO --> HASH[File and SHA-256 Validation]
 HASH --> EXT[External Retention Outside Datacentres]
 EXT --> GET[Independent Retrieval]
 GET --> CMP[Checksum Comparison]
 CMP --> BOOT[Compatible Hardware Boot Test]
 BOOT --> REC[Approved Recovery Exercise]
 MAN[Media Manifest and Change Evidence] --- BUILD
~~~
The build environment may be an approved CVM or temporary Foundation appliance. External storage must not depend on either primary datacentre. See [architecture](docs/architecture.md) and [manager overview](docs/manager-overview.md).

## Prerequisites
Approved change/ticket and owner; confirmed AOS release, hypervisor, server model and firmware; current Nutanix Compatibility Matrix review; supported Foundation version; trusted packages; sufficient workspace; approved transfer path; independent storage; compatible test hardware.

Use authenticated Nutanix KB 3523, the exact Foundation release documentation, compatibility matrix, and OEM procedures.

## Build Environment Preparation
**Existing CVM:** connect using approved access, identify Foundation version using release-specific documentation, confirm compatibility and capacity, and ensure the build will not disrupt production.

**Temporary Foundation appliance:** deploy the approved appliance in an isolated environment, configure required network/DNS/time and package transfer, verify version/compatibility, restrict access, and assign cleanup ownership.

Stop if compatibility, capacity, or operational impact is uncertain.

## Source Package Staging
Obtain the exact AOS installer, AHV or ESXi package, and Foundation package if required. Verify authenticity/checksums, transfer using an approved method, and record filenames, versions, source, checksums, and date in the manifest. Do not mix releases or hypervisor variants without explicit confirmation.

## Phoenix ISO Generation
Use only the command syntax and flags documented for the Foundation release in use. Historical examples may mention -aos-package, -kvm, -esx, or -temp-dir; these are not universal commands. Capture tool version, selected packages, timestamp, and output in the approved change record.

## File Integrity Validation
After confirming the output path, standard Linux checks include:

~~~bash
ls -lh /path/to/phoenix.iso
file /path/to/phoenix.iso
stat /path/to/phoenix.iso
sha256sum /path/to/phoenix.iso
~~~

Review [verify_phoenix_iso.sh](scripts/verify_phoenix_iso.sh) and record results in the [media manifest](templates/media-manifest.csv). A checksum does not prove bootability.

## External Backup and Retention
Select approved storage outside both datacentres. Confirm encryption, access controls, retention/immutability, ownership, and credential recovery. Upload ISO and manifest, record object/version reference and date, and verify independent access. Azure Blob is only an option if approved; this repository does not claim it is configured.

## Retrieval, Boot and Recovery Testing
Retrieve the retained copy, recalculate SHA-256, and compare with the original. Quarantine mismatches. Arrange compatible non-production hardware, boot under an approved test plan, and perform recovery only when explicitly authorized. Record versions, hardware, outcome, and sign-off. Phoenix actions can be destructive; never experiment on production nodes. Engage Nutanix Support for production CVM repair/recovery.

## Security Best Practices
Keep credentials, private keys, customer data, and sensitive inventories out of Git. Use encrypted external storage and approved access. Maintain independent copies and retention ownership. Phoenix is one recovery layer, not a replacement for VM/application backups, cluster configuration backups, network documentation, or encryption-key recovery.

## Troubleshooting
| Symptom | Safe response |
|---|---|
| Foundation version unclear | Stop and consult matching release documentation |
| Target not supported | Do not proceed; verify compatibility/support |
| Workspace low | Recalculate package/temp/output requirements |
| Package transfer fails | Check approved path, permissions, capacity, source integrity |
| ISO missing or too small | Review generator logs and release requirements |
| Retrieved checksum differs | Quarantine, repeat transfer, investigate |
| Boot test fails | Capture hardware/release details and engage Support |

## Repository Contents
- [Architecture](docs/architecture.md)
- [Implementation runbook](docs/implementation-runbook.md)
- [Manager overview](docs/manager-overview.md)
- [Execution checklist](checklists/execution-checklist.md)
- [Media manifest](templates/media-manifest.csv)
- [Verification script](scripts/verify_phoenix_iso.sh)

## Validation Status
Documentation and local file-verification helper are provided. ISO generation, external retrieval, boot testing, and recovery remain unverified until evidence is recorded.

## Contributing
Use feature branches and pull requests. Do not publish credentials, vendor-sensitive material, or production evidence.
