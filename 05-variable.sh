#!/bin/bash
#USERNAME=$1
#PASSWORD=$2

echo "Enter Username: "
read -s USERNAME    # -s option is used to hide the input while typing the password
echo "Enter Password: "
read -s PASSWORD
echo "Username: $USERNAME"   #printing only for learning, usually we don't print these for security purposes
echo "Password: $PASSWORD"  

#use the below command to run the script
#bash 05-variable.sh  
#sh 05-variable.sh will not work because sh does not support read command with -s option