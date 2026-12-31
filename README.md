# Bash Log Analyzer

A lightweight Bash script that analyzes server logs, counts error-level entries, validates file readability and handles analysis failures with exit codes.

## Features

- Checks whether the log file is readable.
- Counts error-level entries using case-insensitive matching.
- Identifies errors based on their severity prefix.
- Distinguishes zero matching entries from analysis failures.
- Returns meaningful exit codes for error handling.

## Usage

Run the script from the project directory containing `sample.log`.

```bash
./log-analyzer.sh
```

### Example Output

```text
Analyzing sample.log
Total error entries: 4
```

## Exit Codes

| Exit Code | Description |
|-----------|-------------|
| 0 | Analysis completed successfully, including zero matching entries. |
| 1 | Log file is missing or unreadable. |
| 2 | Log analysis failed due to a grep error. |
