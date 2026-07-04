#!/bin/bash

clear

echo"=============================================="
echo" AD MONITOR"
echo"============================================="


echo 
echo"When an advertisement appears,"
echo "press CTRL+C to stop recording."
echo

mkdir -p logs

filename=logs/adlog_$(date  +%F_%H-%M-%S).txt

adb logcat > "$filename"

echo 
echo "saved to:"
echo " $filename"

read -p "Press Enter..."
