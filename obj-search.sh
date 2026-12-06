#!/bin/bash

set -x

	username=$(hostname)

	echo $username
	
	read -p "Enter the payth of the object: " path

	if [ -d $path ]; then
		echo "directory exists"

	elif [ -f $path ]; then
                echo "file exists"

	elif [ -L $path ]; then
                echo "Symbolic Link exists"

	elif [ -e $path ]; then
                echo "Path exists.. But file type unnoticed"

	else
		echo "directory doesnt exist"
	fi
