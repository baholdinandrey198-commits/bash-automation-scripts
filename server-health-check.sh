#!/bin/bash

# Server Health Check
# A simple Linux server monitoring script

echo "======================================"
echo "       LINUX SERVER HEALTH CHECK"
echo "======================================"

echo ""
echo "1. HOSTNAME"
hostname

echo ""
echo "2. SYSTEM UPTIME"
uptime -p

echo ""
echo "3. CPU LOAD"
uptime

echo ""
echo "4. MEMORY USAGE"
free -h

echo ""
echo "5. DISK USAGE"
df -h

echo ""
echo "6. TOP 5 PROCESSES BY MEMORY"
ps aux --sort=-%mem | head -n 6

echo ""
echo "======================================"
echo "       HEALTH CHECK COMPLETED"
echo "======================================"
