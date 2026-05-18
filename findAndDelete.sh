#!/usr/bin/env bash

set -euo pipefail

declare -A seen

sudo find / -type f \( -name "pyvenv.cfg" -o -name "activate" \) 2>/dev/null |
while read -r file; do

    if [[ "$(basename "$file")" == "pyvenv.cfg" ]]; then
        venv_dir="$(dirname "$file")"
    else
        venv_dir="$(dirname "$(dirname "$file")")"
    fi

    # Skip duplicates
    if [[ -n "${seen[$venv_dir]:-}" ]]; then
        continue
    fi
    seen[$venv_dir]=1

    echo
    echo "Found venv:"
    echo "  $venv_dir"

    read -rp "Delete this venv? [y/N] " answer </dev/tty

    if [[ "$answer" =~ ^[Yy]$ ]]; then
        sudo rm -rf --one-file-system "$venv_dir"
        echo "[+] Deleted"
    else
        echo "[-] Skipped"
    fi

done