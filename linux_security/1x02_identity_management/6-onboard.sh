#!/bin/bash

USER="$1"
PUBKEY="$2"

useradd -m -s /bin/bash "$USER"
passwd -l "$USER"

HOME_DIR=$(eval echo "~$USER")
mkdir -p "$HOME_DIR/.ssh"
echo "$PUBKEY" >> "$HOME_DIR/.ssh/authorized_keys"

chmod 700 "$HOME_DIR/.ssh"
chmod 600 "$HOME_DIR/.ssh/authorized_keys"
chown -R "$USER:$USER" "$HOME_DIR/.ssh"
