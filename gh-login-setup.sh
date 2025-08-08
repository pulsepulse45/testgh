#!/bin/bash
# Script to ensure GitHub CLI is installed and authenticated via device flow

set -e

# Check if gh is available
if command -v gh >/dev/null 2>&1; then
    echo "gh (GitHub CLI) is already installed."
else
    echo "gh not found, attempting to install..."
    # Try apt first
    if command -v apt >/dev/null 2>&1; then
        sudo apt update
        sudo apt install -y gh
    else
        echo "apt not available. Please manually install gh from https://github.com/cli/cli/releases"
        exit 1
    fi
fi

# Show gh version
gh --version

# Authenticate using device flow (no -p option for protocol)
echo
echo "Starting GitHub authentication (device flow)..."
gh auth login -h github.com -w

# Check auth status
echo
gh auth status

echo
echo "You can now use gh and git with GitHub authentication."
echo "Example:"
echo "  git clone https://github.com/OWNER/REPO.git"
echo "  git push"