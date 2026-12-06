#!/bin/bash

set -x

read -p "Enter the current Log data: " data
val=$(date)
if [[ -z $data ]]; then
	echo "LOG DATA CANNOT BE EMPTY"
else
	if [ -f system.log ]; then
		echo   "$val  :- $data " >> system.log
	else
		echo "LOG FILE NOT FOUND!!"
	fi
fi
