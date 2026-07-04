#!/bin/bash

mkdir -p reports

report="reports/report_$(date +%F_%H-%M-%S).txt"

{
echo "ANDROID AD DETECTIVE REPORT"
echo 
echo "Generated: $(date)"
echo

echo"========================================"
echo"DEVICE INFORMATION"
echo"======================================="

adb shell getprop ro.product.manufacturer
adb shell getprop ro.product.mode

echo

echo "Android Version:"
adb shell getprop ro.build.version.release

echo

echo "Installed Apps:"
adb shell pm list packages | wc -l

}> "$report"

echo
echo "Report Saved"

echo
echo "$report"

echo
read -p "Press Enter..."
