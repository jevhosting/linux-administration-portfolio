#!/bin/bash

# Security monitoring script
# Generated using ChatGPT
# Tested by Jose Vargas on UbuntuLab and CentOS-ServerLab
# Comments and references added using ChatGPT.

# Set command paths for cron. [1]
export PATH=/usr/sbin:/usr/bin:/sbin:/bin

# Set the report directory. [1]
REPORT_DIR="/var/log/security-reports"

# Generate a timestamp. [1,2]
TIMESTAMP=$(date +%Y-%m-%d_%H-%M-%S)

# Set the report filename. [1]
REPORT="$REPORT_DIR/security_$TIMESTAMP.txt"

# Set the initial security status. [1]
STATUS=0

# Create the report directory
# Exit with code 2 if directory creation fails. [1,2]
mkdir -p "$REPORT_DIR" || exit 2

# Protect the report from other users
# Restrict file permissions. [1]
umask 077

# Collect security information
# Group commands in the current shell. [1]
{
    # Display the report header. [1,2,3]
    echo "===== SECURITY REPORT ====="
    echo "Hostname: $(hostname)"
    echo "Date: $(date)"

    # Display the SSH section. [1]
    echo ""
    echo "===== FAILED SSH LOGINS ====="

    # Search for failed SSH passwords in the last 24 hours. [1,4,5]
    FAILED=$(journalctl -u ssh -u sshd --since "24 hours ago" --no-pager | grep -i "failed password")

    # Check if failed SSH logins were found. [1]
    if [ -n "$FAILED" ]; then
        echo "$FAILED"
        STATUS=1
    else
        echo "No failed SSH logins found."
    fi

    # Display the UID 0 section. [1]
    echo ""
    echo "===== ACCOUNTS WITH UID 0 ====="

    # List accounts with UID 0. [6,7]
    awk -F: '$3 == 0 {print $1}' /etc/passwd

    # Check for UID 0 accounts other than root. [1,5,6,7]
    if awk -F: '$3 == 0 {print $1}' /etc/passwd | grep -qvx root; then
        STATUS=1
    fi

    # Display the empty passwords section. [1]
    echo ""
    echo "===== EMPTY PASSWORDS ====="

    # Find accounts with empty passwords. [1,6,8]
    EMPTY=$(awk -F: '$2 == "" {print $1}' /etc/shadow)

    # Check if accounts with empty passwords were found. [1]
    if [ -n "$EMPTY" ]; then
        echo "$EMPTY"
        STATUS=1
    else
        echo "No accounts with empty passwords."
    fi

    # Display the listening ports section. [1]
    echo ""
    echo "===== LISTENING PORTS ====="

    # List listening TCP and UDP ports numerically. [9]
    ss -tuln

    # Display the final security status. [1]
    echo ""
    echo "Security status: $STATUS"

# Save output and error messages to the report. [1]
} > "$REPORT" 2>&1

# Display the report location. [1]
echo "Report saved to: $REPORT"

# Return the final exit code. [1]
exit "$STATUS"

# Sources:
# [1] https://man7.org/linux/man-pages/man1/bash.1.html
# [2] https://www.gnu.org/software/coreutils/manual/
# [3] https://man7.org/linux/man-pages/man1/hostname.1.html
# [4] https://www.freedesktop.org/software/systemd/man/latest/journalctl.html
# [5] https://www.gnu.org/software/grep/manual/grep.html
# [6] https://www.gnu.org/software/gawk/manual/gawk.html
# [7] https://man7.org/linux/man-pages/man5/passwd.5.html
# [8] https://man7.org/linux/man-pages/man5/shadow.5.html
# [9] https://man7.org/linux/man-pages/man8/ss.8.html
# [10] https://chatgpt.com/
