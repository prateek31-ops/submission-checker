#!/bin/bash

type=$((RANDOM % 4))

if [ $type -eq 0 ]; then
    # Special testcase with exactly 7 lucky digits
    echo 7777777

elif [ $type -eq 1 ]; then
    # Special testcase with exactly 4 lucky digits
    echo 4477

else
    # Random testcase

    num=""

    len=$((RANDOM % 15 + 1))

    for ((i=1; i<=len; i++))
    do
        digit=$((RANDOM % 10))
        num="${num}${digit}"
    done

    echo $num
fi