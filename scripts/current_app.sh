#!/bin/bash

clear

echo"=======================CURRENT APP================="
echo

adb shell dumpsys activity activities\
|grep mResumedActivity

echo read -p "Press Enter..."
