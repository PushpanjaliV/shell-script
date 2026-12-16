#!/bin/bash

ID=$(id -u)

TIMESTAMP=$(date +%F-%H-%M-%S)

LOGFILE="/tmp/$0-$TIMESTAMP.log"
echo "Script name: $0"

VALIDATE(){
    if([ $1 -eq 0 ])
    then
        echo "$2...Successfully"
    else
        echo "$2...Failed"
        exit 1
    fi
}
if([ $ID -ne 0 ])
then
    echo "ERROR:Please run this script as root or with sudo"
    exit 1 #if we get error exit with error code 1, we need to give the num other than 0
else
    echo "You are root user"
fi

apt-get update &>> $LOGFILE
apt-get install mysql-server -y &>> $LOGFILE

VALIDATE $? "Installed MYSQL server"  #VALIDATE $1 $2

apt install git -y &>> $LOGFILE

VALIDATE $? "Installed Git"  #VALIDATE $1 $2