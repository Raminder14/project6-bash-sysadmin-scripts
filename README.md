# Project 6 - Bash SysAdmin Scripts

## Overview
Production SysAdmin Bash scripts deployed via Ansible on 
Ubuntu 22.04 VPS. Covers cron scheduling, Anacron, 
packet dropping with iptables and automated admin menus.

## Environment
- **Control Node:** Linux Mint (Local Machine)
- **Managed Node:** Ubuntu 22.04.5 LTS VPS (159.13.46.139)
- **Deployment:** Ansible

## Scripts

### 1. menu.sh - Interactive Admin Menu
- Main control panel for all scripts
- Color coded interface
- Launches all other scripts

### 2. monitor.sh - System Health Monitor
- CPU, Memory, Disk usage
- Running & failed services
- Last logins
- Logs results to /var/log/sysadmin_monitor.log

### 3. user_mgmt.sh - User Management
- Create/delete users
- Change passwords
- Add users to sudo group
- Lock/unlock accounts

### 4. firewall.sh - Firewall & Packet Dropping
- Block/unblock IP addresses
- Block/allow ports
- Drop all incoming traffic
- Save/reset iptables rules

### 5. cron_jobs.sh - Cron & Anacron Manager
- View/add/remove cron jobs
- Schedule disk monitoring
- Daily health checks
- Weekly log cleanup
- Anacron daily/weekly jobs

## Screenshots
![Scripts Deployed](screenshots/scripts-deployed.png)
![Monitor Output](screenshots/monitor-output.png)

## Skills Demonstrated
- Bash Scripting
- Cron & Anacron Scheduling
- iptables Packet Filtering
- User Management Automation
- System Monitoring
- Ansible Deployment

## Contact
- 📧 Email: raminderjitsingh59@gmail.com
- 💼 LinkedIn: [Raminderjeet Dhillon](https://www.linkedin.com/in/raminderjeet-dhillon-220445136/)
- 🐙 GitHub: [Raminder14](https://github.com/Raminder14)
