#!/bin/bash

if [ -f services.log ]; then
	echo " ERROR TO CRITICAL"
	sed 's/ERROR/CRITICAL/' services.log

	echo -e " ----- WARNING LIST -----"
	sed '/WARNING/p' services.log

	echo -e "------ INTIAL THREE DISTURBANCES -----"
	sed -n '1,3p' services.log

	echo -e "===== REMOVING ALL INFO ====="
	sed '/INFO/d' services.log

else
	echo "SERVICE FILE NOT FOUND!!!!  LOOK FOR THE FILE.... "

fi
