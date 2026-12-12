#!/bin/bash
# Author: Sourabh | Roll No: 2601010190

echo "======================================"
echo "SYSTEM INFORMATION REPORT"
echo "Name: Sourabh"
echo "Roll Number: 2601010190"
echo "Date: $(date)"
echo "======================================"

echo
echo "CPU INFORMATION"
cpu_model=$(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')
cpu_cores=$(lscpu | awk -F: '/^CPU\\(s\\)/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')
echo "CPU Model: ${cpu_model:-Not available}"
echo "CPU Cores: ${cpu_cores:-Not available}"

echo
echo "MEMORY INFORMATION"
free -h | awk 'NR==2 {print "Total Memory: " $2; print "Used Memory: " $3}'

echo
echo "TOP 3 PROCESSES BY CPU USAGE"
ps aux --sort=-%cpu | head -4

echo
echo "Report generated successfully."
