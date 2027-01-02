#!/bin/bash

FILE="$1"

# Remove any existing active or commented lines for these settings
sed -i '/^[[:space:]]*#\?[[:space:]]*PermitRootLogin/d' "$FILE"
sed -i '/^[[:space:]]*#\?[[:space:]]*PasswordAuthentication/d' "$FILE"
sed -i '/^[[:space:]]*#\?[[:space:]]*PubkeyAuthentication/d' "$FILE"

# Add the enforced settings at the top (so sshd reads them first)
sed -i '1i PermitRootLogin no\nPasswordAuthentication no\nPubkeyAuthentication yes' "$FILE"

# Validate config, then reload SSH only if valid
sshd -t -f "$FILE" && systemctl reload ssh
