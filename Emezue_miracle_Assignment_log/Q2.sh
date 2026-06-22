#!/bin/bash

read -p "Enter an IP address to search: " ip
if grep -q "$ip" classwork.log;
   then
    echo "IP found in logs"
else
   echo "IP not found"
fi
