#!/bin/bash



GREEN='\033[0;32m'
RED='\033[0;31m'
BLUE='\033[1;34m'
YELLOW='\033[1;33m'
NC='\033[0m'

while true
do

clear

echo -e "${BLUE}"

echo "======================================================================"
echo"                          ANDROID AD DETECTIVE v1.0"
echo"======================================================================="

echo -e "${NC}"

echo "1) Check Device"
echo "2) Current Foreground App"
echo "3) Monitor Ads"
echo "4) Installed Apps"
echo "5) Generate Report "
echo "6) Exit"

echo

read -p "Choose an option: " option

case $option in
1) echo "Checking..."
read -p "Press Enter..."
bash  scripts/check_device.sh
read -p "Press Enter to return to menu..."
;;

2)echo "Current App"
read -p "Press  Enter..."
bash scripts/current_app.sh
read -p "Press Enter to return to menu..."
;;

3)echo "Monitoring..."
read -p "Press Enter..."
bash scripts/monitor_ads.sh
read -p "Press Enter to return to menu..."
;;

4)echo "Apps..."
read -p "Press Enter..."
bash scripts/installed_apps.sh
;;

5)echo "Generating..."
read -p "Press Enter..."
bash scripts/report.sh
read -p "Press Enter to return to menu..."
;;

6)exit
;;

*)
echo "Invalid"
sleep 1
;;

esac

done
