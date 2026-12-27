# Nutanix Phoenix Media — Implementation Runbook

## 1. Scope and safety
This runbook is a planning and execution guide. Exact steps, commands, paths, and flags must be confirmed against the current authenticated Nutanix KB 3523 and documentation for the applicable Foundation release.

Do not treat this document as authorization to make changes. Obtain the required change approval and use non-production/approved test hardware. Phoenix installation and recovery actions can be destructive. Do not run `sudo pkill -9 foundation` or otherwise terminate Foundation processes without a release-specific, approved procedure.

## 2. Prerequisites
- Approved change/ticket and named technical owner.
- Confirmed target AOS release, hypervisor (ESXi or AHV), hypervisor release, server model, firmware, and supported configuration.
- Current Nutanix Compatibility Matrix review.
- Supported Foundation version and build method.
- Approved AOS and hypervisor installer packages from trusted sources.
- Foundation appliance/package where required.
- Sufficient build workspace and output storage capacity.
- Network connectivity and approved transfer path.
- Independent external retention destination with access controls.
- Approved compatible hardware and test plan for boot/recovery validation.

## 3. Inventory the target
Record the target cluster/node configuration from approved sources (for example, Prism inventory and change records). Confirm:
- Cluster and hardware identifiers appropriate for the internal record
- AOS version and desired recovery version
- Hypervisor type and version
- Node/server model and firmware
- Foundation version and supported Phoenix generation path

Do not publish customer identifiers, private addresses, credentials, or sensitive inventory in this public repository.

## 4. Select the build method

### Method A — use an existing CVM
1. Select a suitable CVM under the approved procedure.
2. Connect using approved SSH credentials and access controls.
3. Check the installed Foundation tooling and exact version using the commands documented for that Foundation release.
4. Confirm the tooling supports the target AOS and hypervisor combination.
5. Check available disk capacity and workspace permissions.
6. Confirm the build will not disrupt production services or normal cluster operations.
7. Stop and escalate if tooling, compatibility, capacity, or impact is uncertain.

Do not assume a generic command exists across all CVM/Foundation releases. Use the version-specific Nutanix documentation for exact checks.

### Method B — temporary Foundation VM/appliance
1. Obtain the approved Foundation VM/appliance package.
2. Deploy it in an approved isolated environment following the matching Nutanix guide.
3. Configure required network connectivity, DNS, time, and package-transfer access.
4. Confirm the appliance/Foundation version and target compatibility.
5. Allocate sufficient temporary workspace.
6. Restrict access and record the appliance lifecycle/cleanup owner.

## 5. Stage source packages
1. Obtain the exact supported AOS installer package.
2. Obtain the hypervisor installer package required for the selected variant.
3. Obtain the applicable Foundation appliance/package if required.
4. Verify source authenticity and checksums where provided by Nutanix.
5. Transfer packages using the approved method.
6. Record filenames, versions, source, checksums, and transfer evidence in the media manifest.

Do not substitute an installer from a different release or hypervisor variant without explicit compatibility confirmation.

## 6. Generate Phoenix ISO
1. Reconfirm the Foundation release documentation and supported generation workflow.
2. Confirm required source package paths and available workspace.
3. Use only the command syntax and flags documented for that exact Foundation release.
4. Select the correct hypervisor-specific option/variant.
5. Capture the command, tool version, timestamp, and output in the approved change record. Redact secrets and sensitive host details before storing evidence.
6. Confirm the expected output file is present.

Some historical examples mention flags such as `-aos-package`, `-kvm`, `-esx`, or `-temp-dir`. These are **not universal instructions**. Do not run them until validated against the applicable release documentation.

## 7. Validate the generated file
On a system with standard GNU/Linux tools, adapt the following after confirming the output path:

```bash
ls -lh /path/to/phoenix.iso
file /path/to/phoenix.iso
stat /path/to/phoenix.iso
sha256sum /path/to/phoenix.iso
```

The helper in `scripts/verify_phoenix_iso.sh` performs local file/readability, size, and SHA-256 checks. Review the script before use. Record the resulting checksum and file size in the manifest.

These checks establish file-level integrity only. They do not establish bootability or successful recovery.

## 8. Retain an independent external copy
1. Select an approved repository outside both datacentres (for example, an organization-approved object-storage account).
2. Confirm ownership, access controls, encryption, retention/immutability policy, and recovery of access credentials.
3. Upload the ISO and relevant manifest/checksum using an approved transfer process.
4. Record the storage reference, object/version identifier, upload date, and responsible owner.
5. Confirm the copy is independently accessible without relying on the source datacentre.

Azure Blob Storage may be considered if approved and configured by the organization; this project does not assert that it is already in use.

## 9. Retrieval validation
1. Retrieve the retained object to an approved test location.
2. Calculate SHA-256 on the retrieved copy.
3. Compare it with the original recorded checksum.
4. Record retrieval date, result, operator, and evidence reference.
5. Investigate any mismatch; do not use a mismatched artifact.

A checksum match confirms the retrieved bytes match the recorded source file. It does not prove the ISO boots.

## 10. Boot and recovery validation
1. Arrange compatible, approved test hardware and a maintenance window.
2. Review the applicable Nutanix recovery procedure and compatibility requirements.
3. Boot the media under the approved test plan.
4. If authorized, perform a representative recovery workflow in a non-production test context.
5. Record hardware, firmware, media version, observed results, issues, and sign-off.
6. Do not select destructive installation options on production systems as a test.

If testing an existing CVM repair or production recovery, involve Nutanix Support and follow the approved support procedure.

## 11. Completion and handover
A media item is complete only when the required evidence is recorded:
- Target compatibility confirmed
- Build environment and Foundation version recorded
- Source package versions/checksums recorded
- ISO filename, size, and SHA-256 recorded
- External copy uploaded and retrievable
- Retrieved checksum matches
- Boot/recovery validation status explicitly recorded
- Change and technical owner sign-off captured
- Refresh/expiry review date and retention owner assigned

## 12. Troubleshooting guide
| Symptom | Safe checks |
|---|---|
| Foundation tooling/version unclear | Stop and identify the exact Foundation release; consult its documentation. |
| Target release not listed as supported | Do not proceed; verify compatibility with Nutanix documentation/Support. |
| Insufficient workspace | Recalculate package, temporary, and output space; expand only through approved change. |
| Package transfer fails | Verify approved transfer path, permissions, available space, and source integrity. |
| ISO missing or unexpectedly small | Review generator output/logs and release-specific requirements; do not distribute it. |
| SHA-256 mismatch after retrieval | Quarantine the retrieved copy, repeat transfer, and investigate. |
| Boot test fails | Capture exact versions and hardware details; consult Nutanix Support and compatibility guidance. |

## 13. Authoritative references
- Nutanix Knowledge Base article 3523 (access through the organization's authenticated Nutanix support portal).
- Documentation for the exact Foundation release used.
- Nutanix Compatibility Matrix for the target hardware, AOS, and hypervisor combination.
- Applicable OEM hardware/firmware procedures and approved internal change/DR policies.

Record the exact document revision and review date in the change record. This repository does not reproduce or replace vendor documentation.
