#!/usr/bin/env bash

passwd_file="$1"

while IFS=: read -r user _ uid _; do
  if [[ "$uid" =~ ^[0-9]+$ ]] && (( uid >= 1000 )); then
    groups=" $(id -nG "$user" 2>/dev/null || true) "
    for group in docker disk shadow; do
      if [[ "$groups" == *" $group "* ]]; then
        printf '%s:%s\n' "$user" "$group"
      fi
    done
  fi
done < <(awk -F: '$3 >= 1000 { print $0 }' "$passwd_file")
