#!/bin/bash

echo "================================"
echo "     SYSTEM INFORMATION"
echo "================================"

echo "Date: $(date)"
echo "Username: $(whoami)"
echo "Computer: $(hostname)"

echo ""
echo "Operating System:"
sw_vers

echo ""
echo "Kernel Information:"
uname -a

echo ""
echo "Disk Usage:"
df -h /

echo ""
echo "System Uptime:"
uptime

echo "================================"
