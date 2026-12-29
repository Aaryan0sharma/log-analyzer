#!/usr/bin/env bash
LOG_FILE="sample.log"
if [[ ! -r "$LOG_FILE" ]]; then
    echo "cannot read $LOG_FILE" >&2
    exit 1
fi
echo "Analyzing $LOG_FILE"
ERROR_COUNT=$(grep -ic "^error " "$LOG_FILE")
GREP_STATUS=$?
if [[ "$GREP_STATUS" -gt 1 ]]; then
    echo "Log analysis failed" >&2
    exit "$GREP_STATUS"
fi
echo "Total error entries: $ERROR_COUNT"
