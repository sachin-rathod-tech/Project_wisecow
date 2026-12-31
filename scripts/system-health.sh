
#!/bin/bash

echo "===== SYSTEM HEALTH REPORT ====="
echo "Date: $(date)"
echo

echo "CPU Usage:"
top -bn1 | grep "Cpu(s)" | head -1
echo

echo "Memory Usage:"
free -h
echo

echo "Disk Usage:"
df -h /
echo

echo "Top 5 Processes:"
ps aux --sort=-%cpu | head -6
echo

MEM=$(free | awk '/Mem:/ {printf "%.0f", $3/$2*100}')
DISK=$(df / | awk 'NR==2 {print $5}' | tr -d '%')

echo "===== ALERTS ====="

if [ "$MEM" -gt 80 ]; then
    echo "WARNING: Memory usage is above 80%"
fi

if [ "$DISK" -gt 80 ]; then
    echo "WARNING: Disk usage is above 80%"
fi

echo "===== END ====="

