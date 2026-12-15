#!/bin/bash

FRUITS=("apple" "banana" "cherry" "date" "elderberry")

echo "First fruit: ${FRUITS[0]}"
echo "All fruits: ${FRUITS[@]}"

#The sh shell (Dash on Ubuntu) does not support Bash arrays. That's why we get error.
#use command to run the script
#bash 07-array.sh