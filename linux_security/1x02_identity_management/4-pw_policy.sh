#!/bin/bash

PKG="${1:-libpam-pwquality}"
PAM_FILE="${2:-/etc/pam.d/common-password}"

# 1. Install libpam-pwquality if not already present
if ! dpkg -s "$PKG" >/dev/null 2>&1; then
    apt-get update && apt-get install -y "$PKG"
fi

# 2. Enforce minlen=12 and minclass=3 in common-password
RULE="password requisite pam_pwquality.so retry=3 minlen=12 minclass=3"

if grep -qE '^[[:space:]]*password[[:space:]]+.*pam_pwquality\.so' "$PAM_FILE"; then
    sed -i -E "s|^[[:space:]]*password[[:space:]]+.*pam_pwquality\.so.*|$RULE|" "$PAM_FILE"
elif grep -qE '^[[:space:]]*password[[:space:]]+.*pam_unix\.so' "$PAM_FILE"; then
    sed -i -E "0,/^[[:space:]]*password[[:space:]]+.*pam_unix\.so/{s||$RULE\n&|}" "$PAM_FILE"
else
    echo "$RULE" >> "$PAM_FILE"
fi
