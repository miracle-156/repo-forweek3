#!/bin/bash


LOG_FILE="classwork.log"
DATE=$(date)

# ── Functions ──────────────────────────────

print_header() {
    echo "======================================"
    echo " SECURITY AUDIT REPORT"
    echo " Generated: $DATE"
    echo "======================================"
}

check_failed_logins() {

    echo ""
    echo "--- FAILED LOGIN ATTEMPTS ---"

    FAIL_COUNT=$(grep -c "Failed password" "$LOG_FILE")

    echo "Total: $FAIL_COUNT"

    if [ "$FAIL_COUNT" -gt 10 ]
    then
        echo "STATUS: HIGH — Possible brute force attack"
    elif [ "$FAIL_COUNT" -gt 0 ]
    then
        echo "STATUS: MEDIUM — Some failed attempts"
    else
        echo "STATUS: CLEAN — No failed attempts"
    fi
}

check_top_attackers() {

    echo ""
    echo "--- TOP ATTACKING IPs ---"

    grep -i "Failed password" "$LOG_FILE" \
    | awk '{print $11}' \
    | sort \
    | uniq -c \
    | sort -rn \
    | head -5
}

check_successful_logins() {

    echo ""
    echo "--- SUCCESSFUL LOGINS ---"

    grep -i "Accepted password" "$LOG_FILE" \
    | awk '{print $8, "from", $10, "at", $1, $2, $3}'
}

check_sudo_usage() {

    echo ""
    echo "--- SUDO USAGE ---"

    grep "sudo" "$LOG_FILE"

    if [ $? -ne 0 ]
    then
        echo "No sudo activity found"
    fi
}

# ── Main Program ───────────────────────────

print_header

check_failed_logins

check_top_attackers

check_successful_logins

check_sudo_usage

echo ""
echo "======================================"
echo " Audit complete. Stay secure."
echo "======================================"
