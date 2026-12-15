#!/bin/bash

ID=$(id -u)

VALIDATE(){
    if([ $? -eq 0 ])
    then
        echo "installation successful"
    else
        echo "installation failed"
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

VALIDATE

apt install git -y 

VALIDATE