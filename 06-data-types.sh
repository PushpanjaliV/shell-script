#!/bin/bash

NUMBER1=$1
NUMBER2=$2

SUM=$((NUMBER1 + NUMBER2))
echo "The sum of $NUMBER1 and $NUMBER2 is: $SUM"

echo "number of arguments passed: $#"

echo "All arguments passed: $@"

echo "script name: $0"