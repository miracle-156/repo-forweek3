#!/bin/bash


logfile="classwork.log"

while true
do
  clear
echo "checking latest attack....."

grep -i "failed password" $logfile

sleep 5
done
