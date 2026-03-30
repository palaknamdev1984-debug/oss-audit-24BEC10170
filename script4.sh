#!/bin/bash

LOG_FILE="/var/log/syslog"

echo "===== Advanced Log Analyzer ====="

# Check file existence
if [[ ! -f "$LOG_FILE" ]]
then
    echo "Error: Log file does not exist!"
    exit 1
fi

echo "Analyzing file: $LOG_FILE"

# Total lines
TOTAL_LINES=$(wc -l < "$LOG_FILE")
echo "Total lines: $TOTAL_LINES"

# Count different log levels
ERROR_COUNT=$(grep -ic "error" "$LOG_FILE")
WARNING_COUNT=$(grep -ic "warning" "$LOG_FILE")
INFO_COUNT=$(grep -ic "info" "$LOG_FILE")

echo "Error count   : $ERROR_COUNT"
echo "Warning count : $WARNING_COUNT"
echo "Info count    : $INFO_COUNT"

# Top 5 frequent words (simple analysis)
echo "Top 5 frequent words in log:"
tr -cs '[:alnum:]' '\n' < "$LOG_FILE" | sort | uniq -c | sort -nr | head -5

# Show last 10 lines instead of 5
echo "Last 10 log entries:"
tail -10 "$LOG_FILE"

# Extract today's logs
echo "Today's log entries:"
grep "$(date '+%b %d')" "$LOG_FILE" | tail -5
