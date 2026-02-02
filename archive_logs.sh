#!/bin/bash
# Archive log script for hospital data
set -e

LOG_DIR="hospital_data/active_logs"
ARCHIVE_DIR="hospital_data/archived_logs"
DATE=$(date '+%Y-%m-%d_%H-%M-%S')

menu() {
    echo "Select log to archive:"
    echo "1) Heart Rate (heart_rate.log)"
    echo "2) Temperature (temperature.log)"
    echo "3) Water Usage (water_usage.log)"
    read -p "Enter choice (1-3): " choice
}

archive_log() {
    case $1 in
        1)
            LOG_FILE="heart_rate.log"
            ARCH_SUBDIR="heart_data_archive"
            ;;
        2)
            LOG_FILE="temperature.log"
            ARCH_SUBDIR="temperature_data_archive"
            ;;
        3)
            LOG_FILE="water_usage.log"
            ARCH_SUBDIR="water_usage_data_archive"
            ;;
        *)
            echo "Invalid choice. Exiting."
            exit 1
            ;;
    esac
    SRC="$LOG_DIR/$LOG_FILE"
    DEST="$ARCHIVE_DIR/$ARCH_SUBDIR/${LOG_FILE%.log}_$DATE.log"
    if [ ! -f "$SRC" ]; then
        echo "Error: $SRC does not exist."
        exit 1
    fi
    if [ ! -d "$ARCHIVE_DIR/$ARCH_SUBDIR" ]; then
        echo "Error: Archive directory $ARCHIVE_DIR/$ARCH_SUBDIR missing."
        exit 1
    fi
    echo "Archiving $LOG_FILE..."
    mv "$SRC" "$DEST"
    touch "$SRC"
    echo "Successfully archived to $DEST"
}

menu
archive_log $choice
