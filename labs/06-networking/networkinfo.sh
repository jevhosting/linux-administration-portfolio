#!/bin/bash

# Network Information Script
# Author: Jose Vargas
# Purpose: Display network information for Linux servers

# Create a filename with the date and name
report_file="$(date +%Y-%m-%d)_JoseVargas_NetworkInfo.txt"

# Display output on screen and save it to a file
exec > >(tee "$report_file") 2>&1


echo "================================"
echo "       NETWORK INFORMATION      "
echo "================================"

echo "Hostname:"
hostname

echo "Date:"
date

echo "--------------------------------"
echo "Network Interfaces and IP Addresses:"
ip -br addr

echo "--------------------------------"
echo "Routing Table and Default Gateway:"
ip route

echo "--------------------------------"
echo "DNS Configuration:"
cat /etc/resolv.conf

