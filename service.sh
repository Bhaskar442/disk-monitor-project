#!/bin/bash
LOGFILE="/var/log/service.log"
EMAIL="rbhaskar997@gmail.com"

for SERVICE in "$@"
do 
	systemctl is-active --quiet $SERVICE && \
		echo "$SERVICE is running" >> $LOGFILE || {
		echo "$SERVICE is down. Restarting..." >> $LOGFILE
	systemctl restart $SERVICE
	echo "$SERVICE is restarted | mail -s "service is restarted" $EMAIL"
		}
done
echo "script completed"

	

