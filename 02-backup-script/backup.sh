#!/usr/bin/env bash
# Usage: ./backup.sh <source_dir> <backup_dir> [copies_to_keep]
set -euo pipefail
[ $# -ge 2 ] || { echo "Usage: $0 <source_dir> <backup_dir> [keep]" >&2; exit 1; }
src=$1; dest=$2; keep=${3:-7}
mkdir -p "$dest"
file="$dest/backup-$(date +%Y%m%d-%H%M%S).tar.gz"
tar -czf "$file" -C "$src" .
echo "Created $file"
ls -1t "$dest"/backup-*.tar.gz | tail -n +"$((keep + 1))" | xargs -r rm --
used=$(df -P "$dest" | awk 'NR==2 {print $5}' | tr -d '%')
if [ "$used" -ge 80 ]; then echo "WARNING: disk is ${used}% full" >&2; fi
