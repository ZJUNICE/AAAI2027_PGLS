#!/bin/sh
set -eu
cd "$(dirname "$0")"
for agent in agent_0 agent_1; do
    file="$agent/params_1000000.pkl"
    if [ ! -e "$file" ]; then
        tmp=$(mktemp "$file.XXXXXX")
        trap 'rm -f "$tmp"' EXIT
        cat "$file.part00" "$file.part01" > "$tmp"
        expected=$(awk -v f="$file" '$2 == f {print $1}' SHA256SUMS)
        printf '%s  %s\n' "$expected" "$tmp" | sha256sum -c - >/dev/null
        mv "$tmp" "$file"
        trap - EXIT
    fi
done
sha256sum -c SHA256SUMS
