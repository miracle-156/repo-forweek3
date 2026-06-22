#!/bin/bash

# Define the log file variable
LOG_FILE="class_fn.log"

# --- QUESTION 1: Display Failed Login Attempts ---
show_failed_logins() {
    echo "=== FAILED LOGIN ATTEMPTS ==="
    grep "Failed password" "$LOG_FILE"
}

# --- QUESTION 2: Count Failed Login Attempts ---
count_failed_logins() {
    # Count failed attempts and save to variable
    FAIL_COUNT=$(grep -c "Failed password" "$LOG_FILE")
    echo "Total Failed Login Attempts: $FAIL_COUNT"
}

# --- QUESTION 3: Display Successful Login Information ---
show_successful_logins() {
    # Extract username (column 9) and IP (column 11) to match "user from IP" output format
    grep "Accepted password" "$LOG_FILE" | awk '{print $9, "from", $11}'
}

# --- QUESTION 4: Security Status Check ---
security_status() {
    # Count total failed attempts locally
    STATUS_COUNT=$(grep -c "Failed password" "$LOG_FILE")
    
    if [ "$STATUS_COUNT" -gt 10 ]; then
        echo "WARNING: Possible Brute Force Attack Detected"
    else
        echo "System Status: Normal"
    fi
}

# --- QUESTION 5: Display Sudo Activity ---
show_sudo_activity() {
    # Check if 'sudo' keyword exists in the logs
    if grep -q "sudo:" "$LOG_FILE"; then
        grep "sudo:" "$LOG_FILE"
    else
        echo "No sudo activity found"
    fi
}


# ==========================================
# --- MAIN SCRIPT EXECUTION (Calling them) ---
# ==========================================

show_failed_logins
echo "" # Blank space for clean layout

count_failed_logins
echo ""

show_successful_logins
echo ""

security_status
echo ""

show_sudo_activity

