#!/bin/bash

USER="${1:-junior}"
SUDOERS_FILE="/etc/sudoers.d/junior"

cat <<EOF > "$SUDOERS_FILE"
$USER ALL=(ALL) /usr/bin/systemctl restart apache2, /usr/bin/journalctl
EOF

chmod 0440 "$SUDOERS_FILE"

if ! visudo -cf "$SUDOERS_FILE"; then
    rm -f "$SUDOERS_FILE"
    exit 1
fi
