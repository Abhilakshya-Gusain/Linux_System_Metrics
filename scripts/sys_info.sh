#!/bin/bash

# Linux system operation script

echo '====================================='
echo '            SYSTEM REPORT'
echo '====================================='

echo $'\nHostname: '
hostname

echo $'\nOperating System:'
cat /etc/os-release | grep PRETTY_NAME

echo $'\nKernel Version: '
uname -r

echo $'\nUptime: '
uptime -p

echo $'\nCurrent Date and Time: '
date

echo $'\nMemory Information: '
free -h

echo $'\nDisk Usage: '
df -h /


echo $'\n====================================='

