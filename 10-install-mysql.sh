#!/bin/bash

ID=$(id -u)

if([ $ID -ne 0 ])
then
    echo "ERROR:Please run this script as root or with sudo"
    exit 1 #if we get error exit with error code 1, we need to give the number other than 0
else
    echo "You are root user"
fi

    apt-get update
    apt-get install mysql-server -y