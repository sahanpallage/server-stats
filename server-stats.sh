#!/usr/bin/env bash
# server-stats.sh - basic performance stats for a Linux server

export LC_ALL=C

echo "=== CPU usage ==="
vmstat 1 2 | tail -1 | awk '{printf "Used: %d%%\n", 100 - $15}'

echo
echo "=== Memory usage ==="
free -m | awk '/^Mem:/ {
    used = $2 - $7
    printf "Total: %d MB\n", $2
    printf "Used:  %d MB (%.1f%%)\n", used, used / $2 * 100
    printf "Free:  %d MB (%.1f%%)\n", $7, $7 / $2 * 100
}'

echo
echo "=== Disk usage (/) ==="
df -Pk / | awk 'NR==2 {
    total = $3 + $4
    printf "Used: %.1f GB (%.1f%%)\n", $3 / 1048576, $3 / total * 100
    printf "Free: %.1f GB (%.1f%%)\n", $4 / 1048576, $4 / total * 100
}'

echo
echo "=== Top 5 processes by memory ==="
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 6

echo
echo "=== Top 5 processes by memory"
ps -eo pid,comm,%mem --sort=-%mem | head -n 6