#!/bin/bash

if [ $# -ne 2 ]; then 
	echo -e " Aleast Two Arguements Required "
	echo -e "Command Usage:-"
	echo -e " ./$0 <service> <operation>"
else
	state=$(systemctl show "$1" -p LoadState --value)

	if [[ "$state" == "not-found" || -z "$state" ]]; then
		echo "$1 is not found "
		echo "Either install or check for the function.........."
		exit 1

	else
		case "$2" in 
			start|stop|restart|status)

			echo "Valid action"
			;;
		*)
			echo "Invalid Action"
			exit 1
			;;
		esac

		systemctl "$2" "$1"
	fi
fi
