#!/bin/bash
# Firewall & Packet Dropping Script
# Author: Raminder

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

show_menu() {
    clear
    echo -e "${GREEN}================================${NC}"
    echo -e "${GREEN}     Firewall Management        ${NC}"
    echo -e "${GREEN}================================${NC}"
    echo -e "${YELLOW}1.${NC} Show Current Rules"
    echo -e "${YELLOW}2.${NC} Block IP Address"
    echo -e "${YELLOW}3.${NC} Unblock IP Address"
    echo -e "${YELLOW}4.${NC} Block Port"
    echo -e "${YELLOW}5.${NC} Allow Port"
    echo -e "${YELLOW}6.${NC} Drop All Incoming Traffic"
    echo -e "${YELLOW}7.${NC} Reset Firewall Rules"
    echo -e "${YELLOW}8.${NC} Save Rules"
    echo -e "${YELLOW}9.${NC} Exit"
    echo -e "${GREEN}================================${NC}"
    echo -n "Enter your choice [1-9]: "
}

while true; do
    show_menu
    read choice
    case $choice in
        1)
            echo -e "${YELLOW}Current iptables rules:${NC}"
            iptables -L -n -v
            sleep 5 ;;
        2)
            echo -n "Enter IP to block: "
            read ip
            iptables -A INPUT -s $ip -j DROP
            echo -e "${RED}IP $ip blocked!${NC}"
            sleep 2 ;;
        3)
            echo -n "Enter IP to unblock: "
            read ip
            iptables -D INPUT -s $ip -j DROP
            echo -e "${GREEN}IP $ip unblocked!${NC}"
            sleep 2 ;;
        4)
            echo -n "Enter port to block: "
            read port
            iptables -A INPUT -p tcp --dport $port -j DROP
            echo -e "${RED}Port $port blocked!${NC}"
            sleep 2 ;;
        5)
            echo -n "Enter port to allow: "
            read port
            iptables -A INPUT -p tcp --dport $port -j ACCEPT
            echo -e "${GREEN}Port $port allowed!${NC}"
            sleep 2 ;;
        6)
            echo -e "${RED}WARNING: This will drop ALL incoming traffic!${NC}"
            echo -n "Are you sure? (yes/no): "
            read confirm
            if [ "$confirm" == "yes" ]; then
                iptables -P INPUT DROP
                echo -e "${RED}All incoming traffic dropped!${NC}"
            fi
            sleep 2 ;;
        7)
            iptables -F
            iptables -P INPUT ACCEPT
            iptables -P OUTPUT ACCEPT
            iptables -P FORWARD ACCEPT
            echo -e "${GREEN}Firewall rules reset!${NC}"
            sleep 2 ;;
        8)
            iptables-save > /etc/iptables/rules.v4
            echo -e "${GREEN}Rules saved!${NC}"
            sleep 2 ;;
        9) exit 0 ;;
        *) echo -e "${RED}Invalid option!${NC}"; sleep 1 ;;
    esac
done
