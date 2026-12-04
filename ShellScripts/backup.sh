#!/usr/bin/env bash
# Prepared for Vivan Rajput with Codex assistance.
set -eu
umask 077
if [[ $# -ne 1 ]]; then
    echo 'Usage: ./backup.sh <folder>' >&2
    exit 2
fi
if [[ ! -d "$1" ]]; then
    printf 'Error: folder does not exist: %s\n' "$1" >&2
    exit 2
fi
source_dir=$(cd -- "$1" && pwd -P)
destination="$HOME/DeveloperPortfolio_Backups"
mkdir -p -- "$destination"
destination=$(cd -- "$destination" && pwd -P)
timestamp=$(date '+%Y-%m-%d_%H-%M-%S')
log_result() { printf '%s %s\n' "$timestamp" "$*" >> "$destination/backup.log"; }
case "$destination/" in
    "$source_dir/"*|//*) log_result 'ERROR: backup folder inside source'; echo 'Error: choose a folder outside the backup destination.' >&2; exit 1 ;;
esac
if [[ "$source_dir" == / ]]; then
    log_result 'ERROR: root includes backup folder'
    echo 'Error: the source includes the backup destination.' >&2
    exit 1
fi
filename="backup_${timestamp}.tar.gz"
temporary=$(mktemp "$destination/.backup.XXXXXX")
trap 'rm -f -- "$temporary"' EXIT
if ! tar -czf "$temporary" -C "$(dirname "$source_dir")" -- "$(basename "$source_dir")"; then
    log_result 'ERROR: archive creation failed'
    exit 1
fi
# A hard link publishes a complete file and preserves any same-second backup.
if ! ln -- "$temporary" "$destination/$filename"; then
    log_result "ERROR: could not publish $filename"
    exit 1
fi
size=$(wc -c < "$temporary" | awk '{print $1}')
log_result "OK $filename ($size bytes)"
printf 'Backup successful: %s (%s bytes)\n' "$filename" "$size"
