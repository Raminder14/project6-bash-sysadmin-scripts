#!/bin/bash
# User Management Script
# Author: Raminder

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

show_menu() {
    clear
    echo -e "${GREEN}================================${NC}"
    echo -e "${GREEN}      User Management           ${NC}"
    echo -e "${GREEN}================================${NC}"
    echo -e "${YELLOW}1.${NC} Create New User"
    echo -e "${YELLOW}2.${NC} Delete User"
    echo -e "${YELLOW}3.${NC} List All Users"
    echo -e "${YELLOW}4.${NC} Change User Password"
    echo -e "${YELLOW}5.${NC} Add User to Sudo Group"
    echo -e "${YELLOW}6.${NC} Lock User Account"
    echo -e "${YELLOW}7.${NC} Unlock User Account"
    echo -e "${YELLOW}8.${NC} Exit"
    echo -e "${GREEN}================================${NC}"
    echo -n "Enter your choice [1-8]: "
}

while true; do
    show_menu
    read choice
    case $choice in
        1)
            echo -n "Enter username: "
            read username
            useradd -m -s /bin/bash $username
            echo -e "${GREEN}User $username created!${NC}"
            sleep 2 ;;
        2)
            echo -n "Enter username to delete: "
            read username
            userdel -r $username
            echo -e "${RED}User $username deleted!${NC}"
            sleep 2 ;;
        3)
            echo -e "${YELLOW}All users:${NC}"
            cat /etc/passwd | grep -v nologin | grep -v false
            sleep 3 ;;
        4)
            echo -n "Enter username: "
            read username
            passwd $username
            sleep 2 ;;
        5)
            echo -n "Enter username: "
            read username
            usermod -aG sudo $username
            echo -e "${GREEN}$username added to sudo!${NC}"
            sleep 2 ;;
        6)
            echo -n "Enter username to lock: "
            read username
            usermod -L $username
            echo -e "${RED}$username locked!${NC}"
            sleep 2 ;;
        7)
            echo -n "Enter username to unlock: "
            read username
            usermod -U $username
            echo -e "${GREEN}$username unlocked!${NC}"
            sleep 2 ;;
        8) exit 0 ;;
        *) echo -e "${RED}Invalid option!${NC}"; sleep 1 ;;
    esac
done
