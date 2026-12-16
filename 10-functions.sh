#!/bin/bash

ID=$(id -u)  #-u means user ID (UID)...0 for root user and other than 0 is for non-root user--1000 for ubuntu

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
    exit 1 #if we get error exit with error code 1, we need to give the number other than 0
else
    echo "You are root user"
fi

apt-get update
apt-get install mysql-server -y 

VALIDATE $? "Installed MYSQL server"  #VALIDATE $1 $2

apt install git -y 

VALIDATE $? "Installed Git"  #VALIDATE $1 $2