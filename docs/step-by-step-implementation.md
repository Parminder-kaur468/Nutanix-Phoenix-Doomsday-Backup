# Nutanix Phoenix Recovery Media — Step-by-Step Runbook

> Critical: Phoenix generation and recovery are Foundation-release and platform specific. This is a planning/runbook template, not evidence an ISO was generated or boot-tested. Follow Nutanix KB 3523, the matching Foundation documentation, Compatibility Matrix and OEM procedures. Never test destructive recovery actions on production nodes. Engage Nutanix Support for CVM repair or uncertain recovery.

## Contents
1. Objective and architecture
2. Prerequisites
3. Identify versions and platform
4. Prepare packages and staging
5. Verify Foundation tooling
6. Generate media
7. Validate and checksum
8. Off-site copy and retrieval
9. Boot/recovery test
10. Troubleshooting and security

## 1. Objective and architecture
Maintain approved Phoenix recovery media, source packages and Foundation tooling outside the affected datacentre. Flow: authenticated vendor packages → controlled Foundation host/appliance → ISO + manifest + SHA-256 → encrypted off-site storage → retrieval verification → isolated compatible hardware test. Phoenix does not replace VM/application backups, cluster configuration backups, network documentation or encryption-key recovery.

## 2. Prerequisites
- Approved Nutanix CVM/Foundation environment or approved temporary Foundation appliance.
- Authorized access, change ticket, exact AOS/hypervisor/Foundation versions.
- Official AOS and hypervisor packages, Foundation appliance package.
- Adequate staging/output space, off-site encrypted storage and approved test hardware.
- Do not commit packages, credentials, private keys, serial numbers or production inventory to this public repository.

## 3. Identify versions and platform
On the approved CVM, begin with read-only discovery:
    
    date -Is
    hostname -f
    uname -a
    df -h
    lsblk -f

Record AOS build, hypervisor type/build, Foundation version and hardware model using commands supported by the installed release. Example AOS values previously discussed (7.3.1.6 ESXi and 7.3.1.9 AHV) are planning references only; verify actual values before package selection.

## 4. Prepare packages and staging
Download packages only from authenticated Nutanix portals. Record filename, version, platform, file size, source date and vendor checksum/signature. Create workspace:
    
    mkdir -p ~/phoenix-work/{packages,output,logs}
    cd ~/phoenix-work
    df -h .
    find packages -maxdepth 1 -type f -printf '%f %s bytes\n' | sort
    sha256sum packages/* | tee logs/source-packages.sha256
    sha256sum -c logs/source-packages.sha256

Compare vendor-published checksums/signatures where available. A locally computed checksum alone does not prove authenticity.

## 5. Verify Foundation tooling
Check tooling using release-supported commands and UI. Basic discovery:
    
    command -v foundation || true
    find / -maxdepth 4 -iname '*foundation*' -type f 2>/dev/null | head -50

A file search does not prove correct installation. If required tooling is unavailable, use the approved temporary Foundation VM/appliance workflow; do not install arbitrary software on a production CVM.

## 6. Generate media
Before generation:
1. Confirm exact Phoenix and Foundation versions.
2. Read matching Nutanix KB/release procedure.
3. Confirm target platform and required AOS/hypervisor package arguments.
4. Confirm free disk space, staging path and output path.
5. Obtain change approval and capture the exact command.

Generator flags differ by release. Arguments referring to AOS packages, AHV/KVM or ESXi packages and temporary directories are not universal syntax. Do not guess a command or reuse flags from a different Foundation release. Run only the exact command in the authenticated release documentation. After completion:
    
    echo $?
    find ~/phoenix-work/output -maxdepth 2 -type f -ls

A successful exit status is not proof of bootability or successful recovery.

## 7. Validate and checksum
Set the real output path:
    
    ISO_PATH="/path/to/generated-phoenix.iso"
    test -s "$ISO_PATH" && echo "ISO exists and is non-empty"
    file "$ISO_PATH"
    stat "$ISO_PATH"
    sha256sum "$ISO_PATH" | tee ~/phoenix-work/logs/phoenix-iso.sha256

Compare vendor checksum if provided. Review scripts/verify_phoenix_iso.sh before using it and follow its documented arguments.

## 8. Off-site copy and retrieval
Use approved encrypted storage outside both datacentres. Azure Blob is one possible option only if approved. Authenticate using managed identity or secure credential provider; never embed account keys. Example Azure CLI discovery:
    
    az version
    az account show
    az storage account show --name YOUR_STORAGE_ACCOUNT --resource-group YOUR_RESOURCE_GROUP

Example upload using Microsoft Entra login:
    
    az storage blob upload --account-name YOUR_STORAGE_ACCOUNT --container-name YOUR_CONTAINER --name phoenix/phoenix.iso --file "$ISO_PATH" --auth-mode login
    az storage blob upload --account-name YOUR_STORAGE_ACCOUNT --container-name YOUR_CONTAINER --name phoenix/phoenix-iso.sha256 --file ~/phoenix-work/logs/phoenix-iso.sha256 --auth-mode login

Retrieve to a separate directory and compare:
    
    mkdir -p ~/phoenix-retrieval
    az storage blob download --account-name YOUR_STORAGE_ACCOUNT --container-name YOUR_CONTAINER --name phoenix/phoenix.iso --file ~/phoenix-retrieval/phoenix.iso --auth-mode login
    sha256sum "$ISO_PATH" ~/phoenix-retrieval/phoenix.iso

Values must match. Configure storage firewall, encryption, versioning/immutability and retention. Never make recovery media publicly accessible.

## 9. Boot/recovery test
Validate in four separate stages: file exists/non-zero and checksum recorded; off-site retrieval checksum matches; ISO boots on approved compatible isolated hardware; documented recovery workflow succeeds on representative non-production hardware under vendor/OEM guidance. Record operator, date, hardware, versions, evidence and result. Checksum match does not prove bootability. Never select destructive Install CVM/repair options on production nodes as a test.

## 10. Troubleshooting and security
For generation failures, inspect release-specific logs and contact Nutanix Support; verify compatibility and package integrity. If retrieval checksum differs, quarantine the copy. Restrict access to recovery administrators and audit downloads. Keep encryption keys separately protected. Never use broad process-kill commands such as pkill -9 foundation as generic cleanup; use only a vendor-approved release-specific procedure.
