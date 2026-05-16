#!/bin/bash

# =========================================================================
#   __        __              _         ____                            
#   \ \      / /_ _ _   _  __| | ___   / ___|___  _ __ _ __  ___        
#    \ \    / / _` | | | |/ _` |/ _ \ | |   / _ \| '__| '_ \/ __|       
#     \ \  / / (_| | |_| | (_| |  __/ | |__| (_) | |  | |_) \__ \       
#      \/  \/ \__,_|\__, |\__,_|\___|  \____\___/|_|  | .__/|___/       
#                   |___/                             |_|               
# =========================================================================
# SYSTEM STACK: Docker Container Eviction & Port Release Pipeline
# DEVELOPED BY: Wayde Corps Technology Innovation Lab
# =========================================================================

clear
echo -e "\e[1;31m=========================================================================\e[0m"
echo -e "\e[1;31m⚠️  WARNING: INITIATING WAYDE CORPS CORE INFRASTRUCTURE WIPE\e[0m"
echo -e "\e[1;31m=========================================================================\e[0m"
echo -e "This script will forcefully evict all running AI containers and free port 8000."
echo "-------------------------------------------------------------------------"
read -p "Are you absolutely sure you want to proceed? [y/N]: " CONFIRM < /dev/tty

if [[ ! "$CONFIRM" =~ ^[Yy]$ ]]; then
    echo -e "\e[1;32m❌ WIPE ABORTED. System state remains untouched.\e[0m"
    exit 0
fi

echo -e "\e[1;33m🔄 Terminating all active Docker engine containers...\e[0m"
docker stop $(docker ps -a -q) 2>/dev/null
docker rm $(docker ps -a -q) 2>/dev/null

echo -e "\e[1;33m🧹 Purging unused container layers and freeing socket allocations...\e[0m"
docker network prune -f 2>/dev/null
docker volume prune -f 2>/dev/null

echo -e "\e[1;32m=========================================================================\e[0m"
echo -e "\e[1;36m✅ SYSTEM WIPE COMPLETE! Port 8000 is clean for reinstallation.\e[0m"
echo -e "\e[1;32m=========================================================================\e[0m"
