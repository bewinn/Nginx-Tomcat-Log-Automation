#Verificare root

if [[ $UID != 0 ]]; then
	echo "You are not authorised to execute this script"
	exit 1
else
	echo "You are authorised"
fi

LOG_PATH=/var/log/nginx/error.log
NEW_ARCHIVE=/var/log/nginx/archive
DATE=$(date +"%Y%m%d%H%M")

#Verificare fisier erorr.log

if [[  ! -f  $LOG_PATH ]]; then
        echo "File does not exist"
        exit 1
else
	echo "File exists"
fi

#Verificare size for error.log

FILE_SIZE=$(stat -c%s /var/log/nginx/error.log)

#Verificare folder archive

if [[ ! -d $NEW_ARCHIVE ]]; then
	mkdir $NEW_ARCHIVE -p
fi

#Creare fisier 

if [[ $FILE_SIZE -gt 1000 ]]; then
	echo "Error file reached full size"
	mv $LOG_PATH $NEW_ARCHIVE/error.log.$DATE
	kill -USR1 $(cat /run/nginx.pid)
else
	echo "File not reached maximumum capacity"
fi


