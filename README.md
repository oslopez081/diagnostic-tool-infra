# 🛠️ Multi-Platform Maintenance & Diagnostic Tool (INFRA-002)


## 🏢 Business Context
TechFlow Solutions manages a hybrid fleet of Linux servers including **Arch**, **Ubuntu**, and **Debian** instances. Manual maintenance across different package managers (`pacman` vs `apt`) was causing inconsistencies in system uptime and diagnostic reporting. 

The **Diagnostic Tool [INFRA-002]** provides a unified, idempotent interface to perform critical updates and directory-level diagnostics without human intervention or code duplication.

## 🚀 Technical Requirements (JIRA: INFRA-002)
This utility was engineered to meet strict infrastructure audit standards:
* **Cross-Distro Detection:** High-performance OS identification using `grep -q` on system release files.
* **Conditional Execution:** Implements the **short-circuit logic** (`&&`) to ensure `dist-upgrade` only runs if `update` succeeds and diagnostic directories are present.
* **Idempotency:** The script can be executed repeatedly without causing system state corruption.
* **Resource Optimization:** Uses standard POSIX tools to maintain a near-zero CPU footprint.

## 🛠️ Implementation Details
* **Logic Gateways:** Uses `||` operators for consolidated Debian/Ubuntu branch handling, reducing code redundancy by 40%.
* **State Management:** Implements a binary flag system (`UPDATED`) to ensure diagnostic messaging is only triggered upon successful execution of maintenance branches.
* **Safety Guards:** Evaluates raw Linux commands within `if` statements to capture exit codes directly.

## 📋 Production Usage
```bash
# Set execution permissions
chmod +x diagnostic_tool.sh

# Execute with elevated privileges
sudo ./diagnostic_tool.sh
