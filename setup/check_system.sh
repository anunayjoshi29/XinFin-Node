#!/bin/bash

# Check if Ubuntu
if ! grep -qi "ubuntu" /etc/os-release; then
    echo "ERROR: This script supports only Ubuntu."
    exit 1
fi

# Check Ubuntu version (20.04 or higher)
source /etc/os-release
MIN_VERSION="20.04"
if [ -z "$VERSION_ID" ]; then
    echo "ERROR: Cannot determine Ubuntu version."
    exit 1
fi
if ! printf '%s\n%s\n' "$MIN_VERSION" "$VERSION_ID" | sort -V -C; then
    echo "ERROR: Ubuntu 20.04 or higher is required. Detected version: $VERSION_ID"
    exit 1
fi

# Check architecture (64-bit only)
ARCH=$(uname -m)
if [[ "$ARCH" != "x86_64" && "$ARCH" != "aarch64" && "$ARCH" != "arm64" ]]; then
    echo "ERROR: 64-bit architecture is required. Detected: $ARCH"
    exit 1
fi

# System compatibility check passed
echo "Detected supported Ubuntu ($ARCH)"

