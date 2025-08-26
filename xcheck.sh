#!/bin/bash

echo "### Running xcheck on: " $HOSTNAME

echo "### Current User: " $USER

echo "### All User Accounts on System: "
user_dir=/etc/passwd
echo

echo "### CPU Info: "
sudo dmidecode -t processor
echo

echo "### RAM Info: "
sudo dmidecode -t memory | grep -i "Locator\|Size\|Speed"
echo "### Total installed: "
grep MemTotal /proc/meminfo
echo

echo "### Storage Info: "
lsblk -f
df -h
