#!/bin/bash

LOG_FILE="classwork.log"

# Define the function
check_failed_logins() {
    echo "=== FAILED LOGIN ANALYSIS ==="

    FAIL_COUNT=$(grep -c "Failed password" $LOG_FILE)

   # echo "Total failed attempts: $FAIL_COUNT"#

    if [ $FAIL_COUNT -le 10 ]
    then
        echo "WARNING: High number of failures — possible brute force"
    else
        echo "Status: Normal"
    fi
}

check_successful_logins() {
    echo "=== SUCCESSFUL LOGIN ANALYSIS ==="

    grep "Accepted password" $LOG_FILE | awk '{print $8, $10}'
}

# Call the functions
check_failed_logins

echo ""

check_successful_logins
