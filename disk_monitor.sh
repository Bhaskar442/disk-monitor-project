#!/bin/bash
THRESHOLD=80
PARTITON="/"

USAGE=$(df -h $PARTITION | awk 'NR==2 {print $5}' | sed 's/%//')

echo "disk usage is $USAGE%"

if [ "$USAGE" -gt "$THRESHOLD" ]; then
       echo "Warning:disk usage exceeded $THRESHOLD%"
else

       	echo "disk usage is normal"
fi

