#!/bin/bash
val=$(date)

read -p "Enter the word you need to check in the log : " key


if [[ ! -z "$key" ]]; then
	if [ -f system.log ]; then
		echo -e "=== $val ===" >> log-data

		echo -e "----------KEY MENTIONED----------" >> log-data
		grep -inE "$key" system.log >> log-data
		echo -e "---------- KEY COUNT----------" >> log-data
		grep -icE "$key" system.log >> log-data
		echo "===== ===== ===== ===== ===== =====" >> log-data
	else 
		echo "NO LOG FILE AVAILABLE"
		exit 1
	fi
else
	echo "KEYWORD EMPTY! CHECK THE SEARCH...."
fi


echo "LOG ANALYSIS COMPLETED..... DATA IS FOUND AT LOG-DATA"
