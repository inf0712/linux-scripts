#!/bin/bash
	
	echo "-------- SYSTEM INFORMATION --------"
	
	user=$(whoami)
	host=$(hostname)
	echo "Username : " $user
	echo "System Name : " $host
	Systime=$(uptime)
	echo "System has been ON for " 
	echo $Systime

	echo -e ""
	echo "-------- MEMORY INFORMATION --------"

	ramuse=$(free -h)
	echo "Available free memory : " 
	echo $ramuse

	echo -e ""

	echo "-------- DISK INFORMATION --------"

	disk=&(df -h)
	echo "DISK : "
	echo $disk

	echo -e "======== SERVICE CHECK ========"

	read -p "Enter the service to be monitored: " serv

	if systemctl is-active --quiet $serv ;
	then
		echo $serv " is enabled"
	else
		echo $serv " is disabled"
	fi
