#!/bin/bash

# Server Health Monitor
# Jose Vargas
# Linux Administration - Fall 2026

# Report location and warning limits.
LOGFILE="/var/log/server_health.log"
CPU_LIMIT=85
MEMORY_LIMIT=85
DISK_LIMIT=85

export LC_ALL=C

# Write the report header.
# Source: man date, man hostname
headerWriter() {
    echo "--------------------------------------"
    echo "Server Health Report"
    echo "Server: $(hostname)"
    echo "Date: $(date)"
    echo "--------------------------------------"
}

# Check CPU usage.
# Source: man top, man awk
checkCPU() {
    cpu=$(top -bn2 -d 1 | awk '/Cpu\(s\)/ {cpu=100-$8} END {printf "%.0f", cpu}')

    echo "CPU Usage: $cpu%"

    if [ "$cpu" -ge "$CPU_LIMIT" ]; then
        echo "WARNING: High CPU usage"
    fi

    echo ""
}

# Check memory usage.
# Source: man free, man awk
checkMemory() {
    memory=$(free -m | awk '/^Mem:/ {printf "%.0f", ($2-$7)/$2*100}')

    echo "Memory Usage: $memory%"

    if [ "$memory" -ge "$MEMORY_LIMIT" ]; then
        echo "WARNING: High memory usage"
    fi

    echo ""
}

# Check disk usage.
# Source: man df, man awk
checkDisk() {
    echo "Disk Usage:"

    df -Ph | awk -v limit="$DISK_LIMIT" '
    $1 ~ /^\// {
        print $1, $5, $6
        if ($5+0 >= limit)
            print "WARNING: High disk usage"
    }'

    echo ""
}

# Check network connectivity.
# Source: man ping
checkNetwork() {
    echo "Network Status:"

    for host in 1.1.1.1 8.8.8.8; do
        if ping -c 1 -W 2 "$host" > /dev/null 2>&1; then
            echo "$host: Reachable"
        else
            echo "$host: No response"
        fi
    done

    echo ""
}

# Run all checks once.
# Source: man bash
main() {
    headerWriter
    checkCPU
    checkMemory
    checkDisk
    checkNetwork
}

# Save and display the report.
# Source: man bash, man cat
main > "$LOGFILE" || exit 1
cat "$LOGFILE"
