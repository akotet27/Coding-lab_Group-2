# Coding-lab_Group2: Hospital Data Monitoring & Archival System

## Project Overview
This project automates the collection, archival, and analysis of hospital data logs using Python simulators and interactive shell scripts. It demonstrates proficiency in Linux shell scripting, log management, and data analysis with CLI tools.

## Directory Structure
```
hospital_data/
├── active_logs/
│   ├── heart_rate.log
│   ├── temperature.log
│   └── water_usage.log
├── archived_logs/
│   ├── heart_data_archive/
│   ├── temperature_data_archive/
│   └── water_usage_data_archive/
└── reports/
    └── analysis_report.txt
```

## Components
### Python Simulators
- **heart_rate_monitor.py**: Simulates two heart rate monitors, appending data to `active_logs/heart_rate.log`.
- **temperature_recorder.py**: Simulates two temperature sensors, appending data to `active_logs/temperature.log`.
- **water_consumption.py**: Simulates water usage, appending data to `active_logs/water_usage.log`.

### Shell Scripts
- **archive_logs.sh**: Interactive script to archive selected log files. Moves the log to its archive folder, renames with a timestamp, and creates a new empty log for continued monitoring. Includes error handling for input and missing files.
- **analyze_logs.sh**: Interactive script to analyze selected log files. Counts device entries, records first/last timestamps, and appends results to `reports/analysis_report.txt`.

## Usage
### 1. Start Simulators
Run each simulator in a separate terminal:
```
python3 heart_rate_monitor.py start
python3 temperature_recorder.py start
python3 water_consumption.py start
```

### 2. Archive Logs
Run the archival script and follow the menu:
```
./archive_logs.sh
```

### 3. Analyze Logs
Run the analysis script and follow the menu:
```
./analyze_logs.sh
```

### 4. View Reports
Check the analysis results in:
```
hospital_data/reports/analysis_report.txt
```

## Learning Objectives
- Shell scripting proficiency: Menus, file operations, error handling
- Log management & automation: Archival, rotation, organization
- Data analysis with CLI tools: Extract insights, generate reports

## Submission
- All required files and directories are included
- Scripts are executable and documented
- GitHub repository name: Coding-lab_Group2

## Authors
- Group 2 members (tracked via GitHub commits)


