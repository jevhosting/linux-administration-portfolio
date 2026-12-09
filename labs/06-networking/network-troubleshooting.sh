#!/bin/bash

# Network Troubleshooting Script
# Author: Jose Vargas
# Purpose: Help users troubleshoot common network problems

echo "================================"
echo "     NETWORK TROUBLESHOOTING"
echo "================================"

echo "Select your Linux distribution:"
echo "1) Ubuntu"
echo "2) CentOS"

read -p "Enter your choice: " distro


case "$distro" in
    1)
        echo "You selected Ubuntu."
        ;;
    2)
        echo "You selected CentOS."
        ;;
    *)
        echo "Invalid selection."
	exit 1
        ;;
esac

echo ""
echo "Select a network problem:"
echo "1) No Internet connection"
echo "2) Configure a static IP address"
echo "3) DNS problems"
echo "4) Trace the route to a website"

read -p "Enter your choice: " problem

case "$problem" in
    1)
        echo "Troubleshooting: No Internet Connection"
        echo "Checking network interfaces:"
        ip -br addr

        echo "Checking default gateway:"
        ip route

	echo "Testing Internet connectivity:"
	ping -c 4 1.1.1.1

	if [ "$distro" = "1" ]; then
	echo "Ubuntu: Check network configuration:"
	echo "sudo cat /etc/netplan/*.yaml"
	echo "Check the network service:"
	echo "systemctl status systemd-networkd"

	elif [ "$distro" = "2" ]; then
	echo "CentOS: Check NetworkManager:"
	echo "nmcli device status"
	echo "Check the network service:"
	echo "systemctl status NetworkManager"
	fi
        ;;
    2)

	echo "================================"
	echo "STATIC IP CONFIGURATION"
	echo "================================"

	if [ "$distro" = "1" ]; then
        echo "Ubuntu uses Netplan."
        echo "1. Find the configuration file:"
        echo "   ls /etc/netplan/"
        echo "2. Edit the YAML configuration:"
        echo "   sudo nano /etc/netplan/00-installer-config.yaml"
        echo "3. Set DHCP to false and configure:"
        echo "   - Static IP address and subnet"
        echo "   - Default gateway"
        echo "   - DNS servers"
        echo "4. Test the changes:"
        echo "   sudo netplan try"

	elif [ "$distro" = "2" ]; then
        echo "CentOS uses NetworkManager."
        echo "1. List network connections:"
        echo "   nmcli connection show"
        echo "2. Configure a static IPv4 address:"
        echo "   sudo nmcli connection modify enp1s0 ipv4.method manual"
        echo "3. Configure the IP address, gateway, and DNS."
        echo "4. Reactivate the connection after saving changes."
	fi
	;;
    3)

	echo "================================"
	echo "DNS TROUBLESHOOTING"
	echo "================================"

	echo "Testing connectivity using an IP address:"
	ping -c 4 1.1.1.1

	echo "Testing domaain name resolution:"
	ping -c 4 google.com

	if [ "$distro" = "1" ]; then
        echo "Ubuntu DNS diagnostics:"
        echo "Check DNS servers:"
        echo "   resolvectl status"
        echo "Check the resolver service:"
        echo "   systemctl status systemd-resolved"

	elif [ "$distro" = "2" ]; then
        echo "CentOS DNS diagnostics:"
        echo "Check DNS servers:"
        echo "   nmcli device show"
        echo "Check the resolver configuration:"
        echo "   cat /etc/resolv.conf"
	fi
	;;
    4)
        
	echo "================================"
	echo "TRACE NETWORK ROUTE"
	echo "================================"

	read -p "Enter a website (example: google.com): " website

	echo "Tracing route to $website"

	if command -v tracepath > /dev/null; then
        tracepath "$website"
	else
        echo "tracepath is not installed."
        echo "Ubuntu: sudo apt install iputils-tracepath"
        echo "CentOS: sudo dnf install iputils"
	fi
	;;
    *)
        echo "Invalid problem selection."
        exit 1
        ;;
esac
