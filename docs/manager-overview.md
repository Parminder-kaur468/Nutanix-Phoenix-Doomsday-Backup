# Management Overview — Nutanix Phoenix Doomsday Backup

## Executive summary
This project defines a repeatable way to prepare Nutanix Phoenix recovery media for approved platform configurations, keep an independent copy outside the datacentres, and verify that the retained artifact can be retrieved. It also defines a staged validation process so file integrity is not confused with successful boot or recovery.

## Business value
- Reduces reliance on media stored only within a protected datacentre.
- Makes target release and hypervisor variants explicit.
- Provides traceability through checksums and a media manifest.
- Establishes retrieval and recovery testing as separate controls.
- Clarifies ownership, approval, and evidence requirements.

## Proposed workflow
1. Confirm target AOS, hypervisor, hardware, and Foundation compatibility.
2. Build with a supported Foundation environment: existing suitable CVM or temporary Foundation VM/appliance.
3. Generate media using the exact release-supported procedure.
4. Record file size and SHA-256.
5. Retain a copy in an independently accessible external repository.
6. Retrieve the retained copy and compare checksums.
7. Boot-test and exercise recovery on compatible, approved hardware.

## Validation is layered
- **File check:** file exists, can be read, size and SHA-256 are recorded.
- **Retrieval check:** external copy is retrievable and checksum matches.
- **Boot check:** media boots on compatible approved hardware.
- **Recovery exercise:** an approved representative recovery workflow is completed.

A checksum match alone does not prove bootability or successful recovery.

## Build options
- **Existing CVM:** potentially convenient where its Foundation tooling is supported for the target release and the build has no unacceptable production impact.
- **Temporary Foundation VM/appliance:** provides a separate build environment but requires deployment, network setup, capacity, compatibility checks, and cleanup.

The appropriate option depends on the Foundation release, supportability, operational risk, and change approval.

## Decisions and dependencies
- Which AOS/hypervisor/hardware combinations must be covered?
- Which Foundation version and build method are supported?
- Who owns generation, review, retention, and periodic testing?
- Which independent external repository is approved?
- What encryption, immutability, access, and retention controls apply?
- Which compatible hardware is available for boot/recovery testing?
- What recovery objectives and broader DR dependencies must be documented?

## Risks and controls
| Risk | Control |
|---|---|
| Incorrect release or hypervisor package | Compatibility review and manifest |
| Unsupported Foundation version or flags | Follow exact release documentation; stop if unclear |
| Media exists only in one datacentre | Independent external retention |
| Transfer corruption | SHA-256 comparison after retrieval |
| Media does not boot | Scheduled boot test on compatible hardware |
| Recovery procedure is incomplete | Representative recovery exercise and sign-off |
| Destructive action affects production | Approved change, non-production testing, Support guidance |

## Current project status
This repository currently provides documentation, templates, and a local checksum-verification helper. Actual Phoenix ISO generation, external upload, retrieval, boot testing, and recovery testing are **not confirmed by this repository**. These activities should be marked complete only when evidence is available.

## Suggested status update
“We have documented the Phoenix media workflow and the two supported build-environment approaches to evaluate. The process includes an independent external copy, checksum-based retrieval validation, and separate boot and recovery tests. The next steps are to confirm the target release/hardware matrix, Foundation version, external storage, and approved test window. We will report generation and test completion only after evidence is captured.”
