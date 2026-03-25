#!/usr/bin/zsh
root=$PWD

if [[ -f "$root/config.txt" ]]; then
    rm "$root/config.txt"
fi

for dir in "$root/mods/"*/; do
    [[ -d "$dir" ]] || continue
    rm -rf "$dir"
done