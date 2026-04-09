#!/bin/bash

#Log file location
LOGFILE="/var/log/messages"

#Maximum size in mb before rotation
MAX_SIZE=10

#Bakckup dir
BKUP_DIR="/var/log/backup"

mkdir -p $BKUP_DIR

FILE_SIZE=$(du -m $LOGFILE | cut -f1)

if [ "$FILE_SIZE" -ge "$MAX_SIZE" ]; then
    TIMESTAMP=$(date +"$Y$m$d_$H$M$S")
    BASENAME=$(basename $LOGFILE)

    mv $LOGFILE $BKUP_DIR/${BASENAME}_$TIMESTAMP

    touch $LOGFILE

    echo "Log rotated Successfull at $TIMESTAMP"
else
    echo "Log size under control"
fi