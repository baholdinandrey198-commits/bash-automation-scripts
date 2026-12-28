#!/bin/bash

# Log Analyzer
# Analyzes Linux log files for errors and warnings

LOG_FILE="${1:-$HOME/sample.log}"

echo "======================================"
echo "          LINUX LOG ANALYZER"
echo "======================================"

# Check if log file exists
if [ ! -f "$LOG_FILE" ]; then
    echo "ERROR: Log file not found: $LOG_FILE"
    exit 1
fi

echo ""
echo "Analyzing file: $LOG_FILE"

# Count errors and warnings
ERROR_COUNT=$(grep -c "ERROR" "$LOG_FILE")
WARNING_COUNT=$(grep -c "WARNING" "$LOG_FILE")

echo ""
echo "SUMMARY"
echo "--------------------------------------"
echo "Errors found:   $ERROR_COUNT"
echo "Warnings found: $WARNING_COUNT"

echo ""
echo "ERROR MESSAGES"
echo "--------------------------------------"
if [ "$ERROR_COUNT" -gt 0 ]; then
    grep "ERROR" "$LOG_FILE"
else
    echo "No errors found."
fi

echo ""
echo "WARNING MESSAGES"
echo "--------------------------------------"
if [ "$WARNING_COUNT" -gt 0 ]; then
    grep "WARNING" "$LOG_FILE"
else
    echo "No warnings found."
fi

echo ""
echo "======================================"
echo "       LOG ANALYSIS COMPLETED"
echo "======================================"
