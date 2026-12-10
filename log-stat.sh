#!/bin/bash

if [ -f system.log ]; then
	cnt1=$(awk '$1 == "ERROR:" {count++} END {print count+0}' system.log)
	cnt2=$(awk '$1 == "INFO:" {count++} END {print count+0}' system.log)
	cnt3=$(awk '$1 == "WARNING:" {count++} END {print count+0}' system.log)

	echo "========== LOG STATISTICS =========="
	echo " ERROR entries :  $cnt1"
	echo " INFO entries :  $cnt2"
	echo " WARNING entries :  $cnt3"

	echo "========== ERROR DETAILS =========="
	awk '$1 == "ERROR:" {print $0}' system.log

	
	echo -e "----- TOTAL ISSUES FOUND -----"
	total=$((cnt1 + cnt2 + cnt3))

	echo "TOTAL ENTRIES =  $total "
else
	echo "LOG FILE NOT FOUND !! CHECK THE SYSTEM..."
fi
