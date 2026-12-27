# Architecture

## Purpose
Prepare release- and platform-specific Nutanix Phoenix recovery media, retain an independent copy outside the protected datacentre, and validate that the retained artifact can be retrieved and tested under an approved procedure.

## Logical workflow

```text
Approved source packages + compatibility data
                    |
                    v
       Foundation build environment
          /                    \
 Existing suitable CVM     Temporary Foundation VM/
 with supported tooling    appliance
          \                    /
           v                  v
       Release-supported Phoenix ISO generation
                    |
                    v
       File validation + SHA-256 manifest
                    |
                    v
       Independent external retention
                    |
                    v
       Retrieval + checksum comparison
                    |
                    v
       Approved boot test and recovery exercise
```

## Main components
- **Build environment:** an existing CVM with the correct supported Foundation tooling, or a temporary Foundation VM/appliance prepared according to the relevant Nutanix documentation.
- **Source packages:** the exact AOS and hypervisor installer packages required by the selected target configuration, plus the applicable Foundation appliance/package.
- **Phoenix ISO:** generated output for a specific release, hypervisor, and supported hardware combination.
- **Manifest:** records source versions, target details, file size, SHA-256, storage reference, and validation evidence.
- **External repository:** a separately administered location outside both datacentres. Azure Blob Storage is one possible option if approved by the organization; it is not assumed to be configured.
- **Validation environment:** compatible, approved hardware for boot and recovery testing.

## Build method selection
### Method A — existing CVM
Use only when the selected CVM and its Foundation tooling are confirmed to support the target generation workflow and release. Confirm capacity, package access, and operational impact first.

### Method B — temporary Foundation VM/appliance
Use when an isolated, temporary build environment is preferred or the existing CVM is unsuitable. Confirm appliance version, network access, resources, package compatibility, and cleanup procedure.

The two methods are alternatives. Do not assume that commands, paths, or package requirements are identical between Foundation releases.

## Configuration identity
Treat each media artifact as a distinct configuration. Track at minimum:
- AOS release and package filename
- Hypervisor type and release (for example, ESXi or AHV)
- Server model and supported hardware generation
- Foundation version/appliance package
- Build method and build host reference
- Generation date, operator/change reference, output filename
- File size and SHA-256
- External retention reference and retrieval evidence
- Boot/recovery test status

## Trust boundaries and controls
- Build from approved, authenticated source packages.
- Restrict access to the build environment and external repository.
- Keep credentials and secrets out of this repository and the manifest.
- Retain media outside both datacentres and verify access independently.
- Record approvals and evidence without publishing sensitive infrastructure details.
- Follow retention, encryption, immutability, and access-control requirements set by the organization.

## What this architecture does not cover
Phoenix recovery media is only one part of recovery readiness. Maintain separate backups for workloads and applications, cluster configuration, network and identity dependencies, and encryption keys. Define recovery objectives and ownership in the broader disaster-recovery plan.
