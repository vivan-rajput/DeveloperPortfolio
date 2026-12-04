#!/usr/bin/env bash
# Prepared for Vivan Rajput with Codex assistance.
set -eu
export LC_ALL=C
printf 'System report | Vivan Rajput | %s | %s\n' "${STUDENT_ROLL_NUMBER:-roll number withheld}" "$(date '+%Y-%m-%d %H:%M:%S %Z')"
lscpu | awk -F: '/^[[:space:]]*Model name:/ {sub(/^[ \t]+/, "", $2); print "CPU model: " $2; exit}'
printf 'Physical cores: '
lscpu -p=SOCKET,CORE | awk '!/^#/ && !seen[$0]++ {n++} END {print n+0}'
free -h | awk '/^Mem:/ {print "Memory: " $2 " total, " $3 " used"}'
printf '\nTop 3 processes by CPU usage\n%6s %6s  %s\n' PID CPU% COMMAND
ps -eo pid=,pcpu=,comm= | sort -k2,2nr -k1,1n | head -n 3
printf '\nReport generated successfully.\n'
