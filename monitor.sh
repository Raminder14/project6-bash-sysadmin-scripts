#!/bin/bash
# System Health Monitor
# Author: Raminder

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

LOG_FILE="/var/log/sysadmin_monitor.log"
DATE=$(date '+%Y-%m-%d %H:%M:%S')

echo -e "${GREEN}================================${NC}"
echo -e "${GREEN}     System Health Report       ${NC}"
echo -e "${GREEN}================================${NC}"
echo "Date: $DATE"

# CPU Usage
CPU=$(top -bn1 | grep "Cpu(s)" | awk '{print $2}' | cut -d'%' -f1)
echo -e "\n${YELLOW}--- CPU Usage ---${NC}"
echo "CPU Usage: $CPU%"

# Memory Usage
echo -e "\n${YELLOW}--- Memory Usage ---${NC}"
free -h

# Disk Usage
echo -e "\n${YELLOW}--- Disk Usage ---${NC}"
df -h /

# Running Services
echo -e "\n${YELLOW}--- Running Services ---${NC}"
systemctl list-units --type=service --state=running | head -10

# Failed Services
echo -e "\n${YELLOW}--- Failed Services ---${NC}"
systemctl --failed | head -10

# Last Logins
echo -e "\n${YELLOW}--- Last Logins ---${NC}"
last | head -5

# Log to file
echo "$DATE - CPU: $CPU%" >> $LOG_FILE
echo -e "${GREEN}================================${NC}"
echo -e "Report saved to: $LOG_FILE"
