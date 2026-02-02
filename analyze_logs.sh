#!/bin/bash
# Analyze log script for hospital data
set -e

LOG_DIR="hospital_data/active_logs"
REPORT_FILE="hospital_data/reports/analysis_report.txt"

menu() {
    echo "Select log file to analyze:"
    echo "1) Heart Rate (heart_rate.log)"
    echo "2) Temperature (temperature.log)"
    echo "3) Water Usage (water_usage.log)"
    read -p "Enter choice (1-3): " choice
}

analyze_log() {
    case $1 in
        1)
            LOG_FILE="heart_rate.log"
            LABEL="Heart Rate"
            ;;
        2)
            LOG_FILE="temperature.log"
            LABEL="Temperature"
            ;;
        3)
            LOG_FILE="water_usage.log"
            LABEL="Water Usage"
            ;;
        *)
            echo "Invalid choice. Exiting."
            exit 1
            ;;
    esac
    SRC="$LOG_DIR/$LOG_FILE"
    if [ ! -f "$SRC" ]; then
        echo "Error: $SRC does not exist."
        exit 1
    fi
    echo "Analyzing $LOG_FILE..."
    # Device count
    device_counts=$(awk '{print $2}' "$SRC" | sort | uniq -c)
    # First and last timestamp
    first_ts=$(head -n 1 "$SRC" | awk '{print $1, $2}')
    last_ts=$(tail -n 1 "$SRC" | awk '{print $1, $2}')
    # Write report
    {
        echo "--- Analysis: $LABEL ($LOG_FILE) ---"
        echo "Device counts:"
        echo "$device_counts"
        echo "First entry: $first_ts"
        echo "Last entry: $last_ts"
        echo "Analysis time: $(date)"
        echo "-----------------------------------"
    } >> "$REPORT_FILE"
    echo "Analysis appended to $REPORT_FILE"
}

menu
analyze_log $choice
