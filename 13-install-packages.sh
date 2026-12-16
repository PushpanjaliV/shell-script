#!/bin/bash

ID=$(id -u)

R="\e[31m"
G="\e[32m"
N="\e[0m"

TIMESTAMP=$(date +%F-%H-%M-%S)
LOGFILE="/tmp/$0-$TIMESTAMP.log"

echo "Script started execution at: $TIMESTAMP" &>> $LOGFILE

VALIDATE(){
    if([ $1 -eq 0 ])
    then
        echo -e "$G $2...Successfully $N"
    else
        echo -e "$R $2...Failed $N"
        exit 1
    fi
}

if([ $ID -ne 0 ])
then
    echo -e "$R ERROR:Please run this script as root or with sudo $N"
    exit 1 #if we get error exit with error code 1, we need to give the num other than 0
else
    echo -e "$G You are root user $N"
fi

#echo "All arguments passed: $@"
#git mysql-server vim htop net-tools postfix
#package=git for first iteration, mysql-server for second iteration and so on

for package in $@
do
    apt list --installed $package &>> $LOGFILE #check installed or not
    if([ $? -ne 0 ])            #$? is a special variable which holds the exit status of last executed command. 0 means success and other than 0 means failure
    then                        #$?=0 application is installed and $?=1 application is not installed
        echo -e "$R $package is not installed $N"
        apt install $package -y &>> $LOGFILE
        VALIDATE $? "Installation of $package"  #VALIDATE $1 $2   
    else
        echo -e "$G $package is already installed ... $Y SKIPPING $N"       
    fi
done