#!/bin/bash

echo "### Running xcheck on: " $HOSTNAME
echo "### User is: " $USER
echo

echo "### Normal user accounts on system: "
user_dir=/etc/passwd
cat $user_dir | awk -F '=' '$2 > 1000 {print $0}'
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
