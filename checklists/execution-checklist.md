# Phoenix Media Execution Checklist

Use this checklist with an approved change and the release-specific Nutanix procedure. Check an item only after evidence exists.

## A. Scope and approvals
- [ ] Change/ticket approved and owner assigned
- [ ] Target AOS release confirmed
- [ ] Hypervisor type and release confirmed (ESXi/AHV)
- [ ] Server model, generation, and firmware confirmed
- [ ] Nutanix Compatibility Matrix reviewed
- [ ] Foundation version and supported generation method confirmed
- [ ] Non-production/approved test plan and maintenance window agreed

## B. Build environment
- [ ] Build method selected: existing CVM or temporary Foundation VM/appliance
- [ ] Foundation tooling/appliance version recorded
- [ ] Target release compatibility confirmed
- [ ] Workspace capacity and permissions checked
- [ ] Network and package-transfer path approved
- [ ] Operational impact reviewed
- [ ] Access restricted and credentials handled securely

## C. Source packages
- [ ] Correct AOS package obtained
- [ ] Correct hypervisor package obtained
- [ ] Foundation package/appliance obtained if required
- [ ] Source authenticity/checksums verified where available
- [ ] Filenames and versions recorded in manifest
- [ ] Package transfer evidence recorded

## D. ISO generation
- [ ] Exact release-specific Nutanix procedure reviewed
- [ ] Command syntax and flags confirmed for this Foundation release
- [ ] Correct hypervisor variant selected
- [ ] Build command/output captured in approved evidence location
- [ ] Output ISO exists and expected filename recorded

## E. File validation
- [ ] ISO is readable
- [ ] File size recorded
- [ ] SHA-256 calculated and recorded
- [ ] Manifest updated
- [ ] No credentials or sensitive production details included in evidence

## F. External retention
- [ ] External repository approved and outside both datacentres
- [ ] Encryption/access/retention controls confirmed
- [ ] ISO and checksum/manifest uploaded
- [ ] Storage reference and object/version ID recorded
- [ ] Independent retrieval performed
- [ ] Retrieved SHA-256 matches original

## G. Boot and recovery validation
- [ ] Compatible approved test hardware identified
- [ ] Boot test completed and evidence recorded
- [ ] Representative recovery exercise approved/completed
- [ ] Any failures documented and resolved
- [ ] Technical owner sign-off captured

## H. Handover and lifecycle
- [ ] Runbook and manifest updated
- [ ] Media owner and retention owner assigned
- [ ] Review/refresh date assigned
- [ ] Recovery dependencies documented (workloads, configuration, network, identity, encryption keys)
- [ ] Change closed with evidence references

**Important:** File validation and matching checksums do not establish that media boots or that a recovery will succeed. Do not perform destructive installation/recovery actions on production systems as a test.
