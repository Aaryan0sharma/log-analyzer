#!/usr/bin/env bash
LOG_FILE="sample.log"
if [[ ! -r "$LOG_FILE" ]]; then
    echo "cannot read $LOG_FILE" >&2
    exit 1
fi
echo "Analyzing $LOG_FILE"
