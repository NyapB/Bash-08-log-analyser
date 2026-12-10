# Log Analyser (`loganalyse.sh`)

A command-line Bash tool built to turn raw web server access logs into a clear, one-minute summary report.

Instead of manually scrolling through thousands of log lines to figure out why a site slowed down or which links are broken, this script extracts key traffic metrics, HTTP status code breakdowns, bandwidth usage, and top requested URLs in seconds.

## Features

- **Traffic Overview:** Counts total requests and unique IP visitors.
- **Status Code Breakdown:** Groups responses into `2xx`, `3xx`, `4xx`, and `5xx` classes using exact field matching in `awk`.
- **Bandwidth Calculation:** Sums total bytes transferred and formats the output in Megabytes (MB) to one decimal place.
- **Top 5 Rankings:** Lists the 5 most visited pages, the 5 most active IP addresses, and the 5 most frequent `404` broken links.
- **Safe Input Handling:** Validates file arguments, checks permissions, and handles empty log files cleanly without crashing.

## Prerequisites

- A Unix-like environment (Linux or macOS) with `bash`
- Standard GNU/POSIX core utilities (`awk`, `sort`, `uniq`, `wc`, `head`)

## Installation & Setup

1. Clone the repository or navigate to the project directory.
2. Make the script executable:

   ```bash
   chmod +x loganalyse.sh
   ```

## Usage

Pass a web server log file as the single argument:

```bash
./loganalyse.sh access.log
```

### Example Output

```text
==========================================
Log report: access.log
==========================================
Total requests ........ 5000
Unique visitors ....... 10
2xx / 3xx ............. 3932 / 177
4xx / 5xx ............. 794 / 97
Data sent ............. 33.9 MB

Top 5 pages
   1004 /index.html
    613 /css/style.css
    375 /apply
    351 /blog/bash-tips
    349 /about.html

Top 5 IP addresses
    513 154.73.4.200
    512 41.202.219.70
    508 41.211.10.8
    505 102.244.1.9
    500 154.72.160.3

Top 5 404 pages
    351 /blog/bash-tips
    312 /old-page
     27 /index.html
     26 /css/style.css
     15 /curriculum.pdf
```

### Edge Cases

- **Missing or unreadable file:** Prints a clear usage or error message to `stderr` and exits with status `1`.

  ```bash
  ./loganalyse.sh
  # Usage: ./loganalyse.sh LOGFILE
  ```

- **Empty log file:** Outputs `No data` and exits cleanly with status `0`.

  ```bash
  : > empty.log
  ./loganalyse.sh empty.log
  # No data
  ```

## How It Works

The script is organized into modular functions—one per report section—and relies on standard Unix pipelines rather than loose text searches:

- **`awk`:** Targets exact space-delimited log columns (`$1` for IPs, `$7` for request paths, `$9` for HTTP status codes, and `$10` for response sizes in bytes).
- **`sort | uniq -c | sort -rn | head -5`:** Aggregates identical entries, counts occurrences, sorts numerically in descending order, and grabs the top 5 results.

## Author

**Nyap Becky Beri**

Junior Web Developer

Email: [beribecky8@gmail.com](mailto:beribecky8@gmail.com)
