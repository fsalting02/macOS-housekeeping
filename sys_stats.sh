#!/bin/bash
# system_stats.sh - Collect comprehensive system statistics

echo "=== System Statistics Report ==="
echo "Generated: $(date)"
echo ""

echo "--- CPU Info ---"
sysctl -n machdep.cpu.brand_string
echo "Cores: $(sysctl -n hw.ncpu)"
echo ""

echo "--- Memory Usage ---"
vm_stat | perl -ne '/page size of (\d+)/ and $size=$1; /Pages\s+([^:]+)[^\d]+(\d+)/ and printf("%-16s % 16.2f MB\n", "$1:", $2 * $size / 1048576);'
echo ""

echo "--- Disk Usage ---"
df -h / | tail -1 | awk '{print "Total: "$2" | Used: "$3" | Available: "$4" | Usage: "$5}'
echo ""

echo "--- Top Disk Consumers ---"
du -sh ~/Desktop ~/Downloads ~/Documents ~/Library 2>/dev/null | sort -hr
echo ""

echo "--- Network Stats ---"
netstat -ib | awk 'NR>1 {print $1, "In:", $7, "Out:", $10}'
echo ""

echo "--- Uptime ---"
uptime
