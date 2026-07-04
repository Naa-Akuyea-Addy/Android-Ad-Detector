#!/bin/bash

GREEN='\033[0;32m'
RED='\033[031m'
BLUE='\033[1;34m'
NC='\033[0m'

clear

echo-e "${BLUE}"
echo "=======================DEVICE CHECK==================================="
echo -e "${NC}"

#Check if adb exists
if !command -v adb &> /dev/null
then
   echo -e "${RED}ADB is not installed on this computer.${NC}"
   echo
   read -p "Would you like to install ADB now? (Y/N):" answer

  case "$answer" in
        [Yy])

         echo 
         echo " Updating package lists..."
        sudo apt update

        echo 
        echo "Installing Android Platform Tools..."
        sudo apt install -y android-tools-adb android-tools-fastboot

        ;;
     *)

       echo 
       echo "ADB is required to use Android Ad Detective."
       echo "Exiting..."
       sleep 2
       exit
       ;;

esac

#Verifiy installation
if ! command -v adb &> /dev/null
then
    echo
    echo -e "${RED}ADB installation failed.${NC}"
    exit
fi

echo
echo -e "${GREEN}ADB installed successfully!${NC}"
sleep 2
fi

device=$(adb devices | awk 'NR==2 {print $1}')

if [-z "$device"]
then
echo -e "${RED}No Android device connected.${NC}"
else 
echo -e "${GREEN}Device Connected${NC}"

echo
echo "Device ID  : $device"

model=$(adb shell getprop ro.product.model | tr -d '\r')
android=$(adb shell getprop ro.build.version.release | tr -d '\r')
manufacturer=$(adb shell getrop ro.product.manufacturer | tr -d '\r')

battery=$(adb shell dumpsys battery | grep level | awk '{print $2}')

echo "Manufacturer : $manufacturer"
echo "Model : $model"
echo "Android : $android"
echo "Battery : $battery%"
fi

echo
read - p "Press Enter..."

