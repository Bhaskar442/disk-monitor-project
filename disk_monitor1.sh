#!/bin/bash
THRESHOLD=80
EMAIL="rbhaskar997@gmail.com"
LOGFILE="/var/log/disk1.log"
DATE=$(date)
HOSTNAME=$(hostname)

df -h | awk 'NR>1 {print$5,$6}'| while read output
do 
	USAGE=$(echo $output | awk '{print$1}'| sed 's/%//')
	PARTITION=$(echo $output | awk '{print $2}')
	if [ "$USAGE" -gt "$THRESHOLD" ]; then
		echo "$DATE |$HOSTNAME |warning: disk usage is high $PARTITION ($USAGE%)" | mail -s "disk usage alert on server" $EMAIL
	else
		echo "$DATE |$HOSTNAME| disk usage is normal on $PARTITION" >> $LOGFILE
	fi
done

