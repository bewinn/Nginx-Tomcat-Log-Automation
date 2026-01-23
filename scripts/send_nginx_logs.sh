
LOG_SOURCE="/var/log/nginx/access.log"
DEST_SERVER="bucsaarmand@IP_STORAGE_SERVER"  # IP-ul serverului tău de Storage
DEST_PATH="/home/bucsaarmand/nginx_logs_archive"
TIMESTAMP=$(date +%Y-%m-%d_%H-%M-%S)


scp $LOG_SOURCE $DEST_SERVER:$DEST_PATH/nginx_access_$TIMESTAMP.log

if [ $? -eq 0 ]; then
         echo "Log-ul Nginx A a fost trimis la storage cu succes!"
else
         echo "Eroare la transferul logurilor!"
fi
