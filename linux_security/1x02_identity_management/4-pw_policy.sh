#!/bin/bash

PAM_FILE="${2:-/etc/pam.d/common-password}"

if ! dpkg -s "${1:-libpam-pwquality}" >/dev/null 2>&1; then
    apt-get update && apt-get install -y $1
fi

RULE="password requisite pam_pwquality.so retry=3 minlen=12 minclass=3"

if grep -qE '^[[:space:]]*password[[:space:]]+.*pam_pwquality\.so' "$PAM_FILE"; then
    sed -i -E "s|^[[:space:]]*password[[:space:]]+.*pam_pwquality\.so.*|$RULE|" "$PAM_FILE"
elif grep -qE '^[[:space:]]*password[[:space:]]+.*pam_unix\.so' "$PAM_FILE"; then
    sed -i -E "0,/^[[:space:]]*password[[:space:]]+.*pam_unix\.so/{s||$RULE\n&|}" "$PAM_FILE"
else
    echo "$RULE" >> "$PAM_FILE"
fi
