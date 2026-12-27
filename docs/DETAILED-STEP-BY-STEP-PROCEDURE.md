# Detailed Step-by-Step Procedure: Nutanix Phoenix Recovery Media

> This is a controlled runbook template, not evidence an ISO has been generated or tested. Foundation/Phoenix syntax is release-specific. Follow Nutanix KB 3523, matching Foundation documentation, compatibility guidance and OEM procedures. Never test destructive recovery actions on production nodes.

## 1. Define recovery scope
Maintain approved Phoenix media, matching AOS/hypervisor packages and Foundation appliance package (subject to licensing), a manifest, checksums, encrypted off-site copy and documented retrieval/boot test. Phoenix does not replace VM/application backups, cluster configuration backups, network documentation or encryption-key recovery.

## 2. Collect version information
From an approved session, begin with read-only commands:
    
    date -Is
    hostname -f
    uname -a
    df -h
    lsblk -f

Record exact AOS build, hypervisor type/build (AHV or ESXi), Foundation version and hardware model using supported Nutanix UI/CLI. Previously discussed AOS values are examples only; verify actual versions.

## 3. Select approved generation environment
Use only the method supported for your Foundation release: existing CVM workflow when explicitly approved, or a temporary Foundation VM/appliance. Do not install arbitrary tooling on a production CVM. If tooling is missing or the CVM is unhealthy, stop and engage Nutanix Support.

## 4. Prepare workspace and packages
    
    mkdir -p ~/phoenix-work/{packages,output,logs}
    chmod 700 ~/phoenix-work
    cd ~/phoenix-work
    df -h .
    df -i .

Download packages only from authenticated Nutanix sources using approved transfer. Record version, platform, file size and vendor checksum/signature:
    
    find packages -maxdepth 1 -type f -printf '%f,%s bytes\n' | sort | tee logs/package-inventory.txt
    sha256sum packages/* | tee logs/source-packages.sha256
    sha256sum -c logs/source-packages.sha256

Compare with vendor-published checksums/signatures. A locally calculated checksum alone does not prove authenticity.

## 5. Verify Foundation tooling
    
    command -v foundation || true
    foundation --help

Confirm the exact Foundation version through its supported interface. If unavailable, follow the matching appliance procedure; do not guess binary paths or install arbitrary packages.

## 6. Confirm generation command
Before generation, confirm the applicable KB 3523, Foundation release notes, supported AOS/hypervisor combination, target platform, package arguments, staging/output paths and disk requirements. Obtain change approval and record the exact vendor-documented command. Flags such as AOS package, KVM/AHV, ESXi or temporary directory options are not universal. Never guess the generator syntax.

## 7. Verify generated ISO
After the vendor procedure completes:
    
    echo $?
    find ~/phoenix-work/output -maxdepth 2 -type f -ls
    ISO_PATH="/actual/path/to/phoenix.iso"
    test -s "$ISO_PATH" || { echo "ISO missing or empty"; exit 1; }
    file "$ISO_PATH"
    stat "$ISO_PATH"
    sha256sum "$ISO_PATH" | tee ~/phoenix-work/logs/phoenix-iso.sha256

Review the repository verifier before use:
    
    sed -n '1,240p' scripts/verify_phoenix_iso.sh

Use only arguments documented by that script. A checksum does not prove bootability.

## 8. Store an off-site copy
Use approved encrypted storage outside both datacentres. Azure Blob is an option only if approved. For Entra authentication:
    
    az version
    az login
    az account show
    az storage account show --name STORAGE_ACCOUNT --resource-group RESOURCE_GROUP

Example upload:
    
    az storage blob upload --account-name STORAGE_ACCOUNT --container-name CONTAINER --name recovery/phoenix.iso --file "$ISO_PATH" --auth-mode login
    az storage blob upload --account-name STORAGE_ACCOUNT --container-name CONTAINER --name recovery/phoenix-iso.sha256 --file ~/phoenix-work/logs/phoenix-iso.sha256 --auth-mode login

Replace placeholders and grant only required storage permissions. Never put account keys or SAS tokens in Git.

## 9. Retrieve and compare
    
    mkdir -p ~/phoenix-retrieval
    az storage blob download --account-name STORAGE_ACCOUNT --container-name CONTAINER --name recovery/phoenix.iso --file ~/phoenix-retrieval/phoenix.iso --auth-mode login
    sha256sum "$ISO_PATH" ~/phoenix-retrieval/phoenix.iso

Hashes must match. Quarantine a mismatched copy and investigate.

## 10. Boot and recovery test
Use compatible, isolated, non-production hardware and vendor/OEM instructions:
1. Confirm hardware and network isolation.
2. Boot media without selecting destructive actions.
3. Confirm recovery environment loads.
4. If required, test the recovery workflow on a representative non-production target.
5. Record operator, date, hardware, versions, evidence and result.
6. Never select Install CVM, reimage or repair options on production nodes as a test.

## 11. Maintenance and troubleshooting
For generation failures, verify package integrity, Foundation version, compatibility and free space; inspect release-specific logs and contact Nutanix Support. Do not use broad commands such as pkill -9 foundation as generic cleanup. Maintain a version/platform/hash/retrieval-test/boot-test matrix. Protect recovery media and encryption keys separately.
