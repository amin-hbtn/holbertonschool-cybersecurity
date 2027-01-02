#!/bin/bash
passwd_file="$1"
while read -r line; do
  IFS=: read -r user _ uid _ <<< "$line"
  if [[ "$uid" =~ ^[0-9]+$ ]] && (( uid >= 1000 )); then
    groups="$(id -nG "$user" 2>/dev/null || true)"
    for group in docker disk shadow; do
      if printf '%s\n' "$groups" | tr ' ' '\n' | grep -qx "$group"; then
        printf '%s:%s\n' "$user" "$group"
      fi
    done
  fi
done < <(awk -F: '$3 >= 1000 { print $0 }' "$passwd_file")
