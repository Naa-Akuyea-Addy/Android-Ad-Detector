#!/bin/bash

clear

echo"===========================INSTALLED APPS===================="
echo

adb shell pm list packages \
| sed 's/package://'

echo
echo"----------------------------------------------------------------"

count=$(adb shell pm list packages | wc -l)

echo "Total Installed Apps : $count"

echo
read -p "Press Enter..."
