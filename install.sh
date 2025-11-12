#!/usr/bin/env bash

script_path="${0%/*}"
find "$script_path" -path "$script_path/.git" -prune -o -name "README.md" -prune -o -name "install.sh" -prune -o -type f -print | while read -r src; do
    perm=$(stat -c%a "$src")
    dest="$HOME/${src#$script_path/}"
    install -Dv -m"$perm" "$src" "$dest"
done
