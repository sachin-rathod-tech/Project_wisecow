#!/bin/bash

LOG_FILE=$1

if [ -z "$LOG_FILE" ] || [ ! -f "$LOG_FILE" ]; then
    echo "Usage: $0 <log-file>"
    exit 1
fi

echo "===== LOG ANALYSIS ====="

echo
echo "404 Errors:"
grep '" 404 ' "$LOG_FILE" | wc -l

echo
echo "Top 5 Requested Pages:"
awk -F'"' '{print $2}' "$LOG_FILE" | awk '{print $2}' | sort | uniq -c | sort -nr | head -5

echo
echo "Top 5 IP Addresses:"
awk '{print $1}' "$LOG_FILE" | sort | uniq -c | sort -nr | head -5

echo
echo "===== END ====="
