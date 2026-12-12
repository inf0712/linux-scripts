#!/bin/bash

log_msg(){
	local severity=$1
	local msg=$2

	timestamp=$(date "+%Y-%m-%d  %H:%M:%S")

	echo " $timestamp: [$severity] : $msg " >> system.log

}

log_msg "WARNING" "TEST SUCCESS"
log_msg "ERROR" "UNSUCCESSFUL MESSAGE TRANSFER"
