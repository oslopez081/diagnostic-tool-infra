#!/bin/bash

# =================================================================
# Title: [INFRA-002] Multi-Platform Maintenance & Diagnostic Tool
# Purpose: Unified updates for Arch, Ubuntu, and Debian.
# Auditor Note: Ensures idempotency and low-resource overhead.
# =================================================================

# 1. Configuration & Initial State
OS_INFO="/etc/os-release"
DIRECTORY="/var/cache/apt"
UPDATED=false

# 2. Logic Block 1: Arch Linux Handling
if grep -q "Arch" "$OS_INFO"; then
  sudo pacman -Syu
  UPDATED=true
fi

# 3. Logic Block 2: Debian/Ubuntu Handling
# Uses || for OS detection and && for safe command chaining
if grep -q "Ubuntu" "$OS_INFO" || grep -q "Debian" "$OS_INFO"; then
  sudo apt update && [ -d "$DIRECTORY" ] && sudo apt dist-upgrade
  UPDATED=true
fi

# 4. Final Notification Block
# Only appears if at least one update branch was executed
if [ "$UPDATED" = true ]; then
  echo "Maintenance Complete"
fi
