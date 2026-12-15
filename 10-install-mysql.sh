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
    apt-get install mysqlll-server -y

    #need to validate the installation of mysql-server, we can check the status of mysql service
    systemctl status mysql.service
    if([ $? -eq 0 ])
    then
        echo "mysql-server installed successfully"
    else
        echo "mysql-server installation failed"
        exit 1
    fi