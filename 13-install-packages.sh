#!/bin/bash

ID=$(id -u)

R="\e[31m"
G="\e[32m"
N="\e[0m"

if([ $ID -ne 0 ])
then
    echo -e "$R ERROR:Please run this script as root or with sudo $N"
    exit 1 #if we get error exit with error code 1, we need to give the num other than 0
else
    echo -e "$G You are root user $N"
fi

echo "All arguments passed: $@"