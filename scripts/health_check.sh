#!/bin/bash

echo "=========================================="
echo "  SERVER HEALTH CHECK: $(hostname)"
echo "  Timestamp: $(date)"
echo "=========================================="

echo -e "\n[1] NGINX SERVICE STATUS"
if systemctl is-active --quiet nginx; then
    echo "Status: RUNNING"
else
    echo "Status: DOWN (Run 'sudo nginx -t' or 'journalctl -xeu nginx')"
fi

echo -e "\n[2] LISTENING PORTS (HTTP/SSH)"
ss -tulpn | grep -E ':80|:22' || echo "Warning: Ports 80 or 22 not listening!"

echo -e "\n[3] DISK USAGE (/)"
df -h / | awk 'NR==1 || NR==2 {print $1, $2, $3, $4, $5}'

echo -e "\n[4] MEMORY USAGE"
free -h | awk 'NR==1 || NR==2 {print $1, $2, $3, $4, $7}'

echo -e "\n[5] TOP CPU PROCESSES"
ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 4

echo -e "\n=========================================="
