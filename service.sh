#!/bin/bash
LOGFILE="/var/log/service.log"

for service in "$@"
do 
	systemctl is-active --quiet $SERVICE && \
		echo "$SERVICE is running" >> $LOGFILE || {
		echo "$SERVICE is down. Restarting..." >> $LOGFILE
	systemctl restart $SERVICE
		}
done
echo "script completed"

	

