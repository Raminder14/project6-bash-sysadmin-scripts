#!/bin/bash
# Cron & Anacron Management Script
# Author: Raminder

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

show_menu() {
    clear
    echo -e "${GREEN}================================${NC}"
    echo -e "${GREEN}    Cron & Anacron Manager      ${NC}"
    echo -e "${GREEN}================================${NC}"
    echo -e "${YELLOW}1.${NC} View Current Cron Jobs"
    echo -e "${YELLOW}2.${NC} Add Disk Usage Monitor (Every Hour)"
    echo -e "${YELLOW}3.${NC} Add Daily System Health Check"
    echo -e "${YELLOW}4.${NC} Add Weekly Log Cleanup"
    echo -e "${YELLOW}5.${NC} Add Anacron Daily Job"
    echo -e "${YELLOW}6.${NC} Add Anacron Weekly Job"
    echo -e "${YELLOW}7.${NC} Remove Cron Job"
    echo -e "${YELLOW}8.${NC} View Anacron Jobs"
    echo -e "${YELLOW}9.${NC} Exit"
    echo -e "${GREEN}================================${NC}"
    echo -n "Enter your choice [1-9]: "
}

while true; do
    show_menu
    read choice
    case $choice in
        1)
            echo -e "${YELLOW}Current Cron Jobs:${NC}"
            crontab -l
            sleep 3 ;;
        2)
            (crontab -l; echo "0 * * * * df -h >> /var/log/disk_usage.log") | crontab -
            echo -e "${GREEN}Disk monitor added - runs every hour!${NC}"
            sleep 2 ;;
        3)
            (crontab -l; echo "0 6 * * * bash /opt/scripts/monitor.sh >> /var/log/health.log") | crontab -
            echo -e "${GREEN}Daily health check added - runs at 6AM!${NC}"
            sleep 2 ;;
        4)
            (crontab -l; echo "0 0 * * 0 find /var/log -name '*.log' -mtime +7 -delete") | crontab -
            echo -e "${GREEN}Weekly log cleanup added - runs every Sunday!${NC}"
            sleep 2 ;;
        5)
            echo "1 5 sysadmin-daily run-parts /etc/cron.daily" >> /etc/anacrontab
            echo -e "${GREEN}Anacron daily job added!${NC}"
            sleep 2 ;;
        6)
            echo "7 10 sysadmin-weekly run-parts /etc/cron.weekly" >> /etc/anacrontab
            echo -e "${GREEN}Anacron weekly job added!${NC}"
            sleep 2 ;;
        7)
            echo -e "${YELLOW}Current jobs:${NC}"
            crontab -l
            echo -n "Enter line number to remove: "
            read linenum
            crontab -l | sed "${linenum}d" | crontab -
            echo -e "${RED}Job removed!${NC}"
            sleep 2 ;;
        8)
            echo -e "${YELLOW}Anacron Jobs:${NC}"
            cat /etc/anacrontab
            sleep 3 ;;
        9) exit 0 ;;
        *) echo -e "${RED}Invalid option!${NC}"; sleep 1 ;;
    esac
done
