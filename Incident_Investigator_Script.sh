#!/bin/bash

########################################
# Incident Investigator Script
########################################

# 1.root
if [[ "$EUID" -ne 0 ]]; then
    echo "[!] You are not root. Please run this script as root (sudo). Exiting."
    exit 1
fi

REPORT="incident_report.txt"
LOGS="important_logs.txt"

> "$REPORT"
> "$LOGS"

########################################
# 2. Incident Report – incident_report.txt
########################################

echo "Incident Investigator Report" >> "$REPORT"
echo "===== Start Date and Time =====" >> "$REPORT"
date >> "$REPORT"
echo "" >> "$REPORT"

echo "===== System Information =====" >> "$REPORT"
uname -a >> "$REPORT"
echo "" >> "$REPORT"

echo "===== Network Interfaces =====" >> "$REPORT"
ifconfig -a >> "$REPORT"
echo "" >> "$REPORT"

echo "===== Network Statistics =====" >> "$REPORT"
netstat -ano >> "$REPORT"
echo "" >> "$REPORT"

echo "===== Processes =====" >> "$REPORT"
ps -axu >> "$REPORT"
echo "" >> "$REPORT"

echo "===== Routing Table =====" >> "$REPORT"
route -n >> "$REPORT"
echo "" >> "$REPORT"

echo "===== End Date and Time =====" >> "$REPORT"
date >> "$REPORT"
echo "" >> "$REPORT"

########################################
# 3. Important logs – important_logs.txt
########################################

echo "===== Important Authentication & Login Logs =====" >> "$LOGS"
echo "" >> "$LOGS"

# /var/log/auth.log
echo "===== /var/log/auth.log =====" >> "$LOGS"
if [[ -f /var/log/auth.log ]]; then
    cat /var/log/auth.log >> "$LOGS"
else
    echo "[!] /var/log/auth.log not found." >> "$LOGS"
fi
echo "" >> "$LOGS"

# /var/log/btmp 
echo "===== Failed Login Attempts (lastb) =====" >> "$LOGS"
if command -v lastb >/dev/null 2>&1; then
    lastb >> "$LOGS"
else
    echo "[!] lastb command not available." >> "$LOGS"
fi
echo "" >> "$LOGS"

echo "===== Login History (last) =====" >> "$LOGS"
if command -v last >/dev/null 2>&1; then
    last >> "$LOGS"
else
    echo "[!] last command not available." >> "$LOGS"
fi
echo "" >> "$LOGS"

echo "[+] Done. Reports created:"
echo "    - $REPORT"
echo "    - $LOGS"
