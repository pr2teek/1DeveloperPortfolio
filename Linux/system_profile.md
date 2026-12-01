# Linux System Profile

## 1. Environment
- Platform: GitHub Codespaces
- Operating System: Ubuntu 24.04.5 LTS
- Kernel: Linux 6.8.0
- Architecture: x86_64
- Environment Type: Cloud-based Linux container

## 2. CPU Information
- Processor: AMD EPYC 7763 64-Core Processor
- CPU Architecture: x86_64
- Available CPUs: 2
- Threads per Core: 2
- CPU Vendor: AuthenticAMD

## 3. Memory Information
- Total Memory: 7.8 GiB
- Used Memory: 2.1 GiB
- Available Memory: 5.6 GiB
- Swap Memory: 0 B

## 4. Storage Devices
- /dev/sda: 45 GB
- /dev/sdb: 30 GB
- /dev/sdc: 512 GB

## 5. Filesystem Information
- Root Overlay: 32 GB
- Root Overlay Usage: 38%
- /dev/root: 29 GB
- /dev/sda1: 44 GB

## 6. Process Management
Process information was inspected using:
- ps aux
- ps aux | head -15

The output included VS Code server,
extension host and Codespaces processes.

## 7. Commands Used
- uname -a
- cat /etc/os-release
- lscpu
- free -h
- lsblk
- df -h
- ps aux

## 8. Conclusion
The Linux environment was successfully inspected
using GitHub Codespaces running Ubuntu 24.04.5 LTS.

CPU, memory, storage, filesystem and process
information were collected for this project.

Note: Resource values represent a snapshot of
the cloud environment and may change over time.
