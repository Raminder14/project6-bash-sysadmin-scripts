#!/bin/bash
# SysAdmin Menu Script
# Author: Raminder

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

show_menu() {
    clear
    echo -e "${GREEN}================================${NC}"
    echo -e "${GREEN}     SysAdmin Control Panel     ${NC}"
    echo -e "${GREEN}================================${NC}"
    echo -e "${YELLOW}1.${NC} System Health Check"
    echo -e "${YELLOW}2.${NC} User Management"
    echo -e "${YELLOW}3.${NC} Firewall Management"
    echo -e "${YELLOW}4.${NC} Cron Job Management"
    echo -e "${YELLOW}5.${NC} View System Logs"
    echo -e "${YELLOW}6.${NC} Exit"
    echo -e "${GREEN}================================${NC}"
    echo -n "Enter your choice [1-6]: "
}

while true; do
    show_menu
    read choice
    case $choice in
        1) echo "Running System Health Check..."; bash /opt/scripts/monitor.sh ;;
        2) echo "Opening User Management..."; bash /opt/scripts/user_mgmt.sh ;;
        3) echo "Opening Firewall Management..."; bash /opt/scripts/firewall.sh ;;
        4) echo "Opening Cron Management..."; bash /opt/scripts/cron_jobs.sh ;;
        5) echo "Viewing logs..."; tail -50 /var/log/syslog | less ;;
        6) echo "Goodbye!"; exit 0 ;;
        *) echo -e "${RED}Invalid option!${NC}"; sleep 1 ;;
    esac
done

