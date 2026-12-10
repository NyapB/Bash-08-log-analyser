#!/bin/bash

#file safety checks
if [[ $# -ne 1 ]]; then
    echo "Usage: $0 LOGFILE">&2
    exit 1
fi

log="$1"

if [[ ! -f "$log" ]]; then
    echo "Error: $log is not a file">&2
    exit 1
fi

if [[ ! -r "$log" ]]; then
    echo "Error: $log is unreadable">&2
    exit 1
fi

if [[ ! -s "$log" ]]; then
    echo "No data"
    exit 0
fi

#functions
total_requests(){
    total=$(wc -l < "$log")
    echo "Total requests ........ $total"
}

unique_visitors(){
    unique=$(awk '{print $1}' "$log" | sort | uniq | wc -l)
    echo "Unique visitors ....... $unique"
}

status_codes(){
    awk '{
        first_digit=substr($9, 1, 1)
        if ( first_digit == "2" ) {c2++}
        else if ( first_digit == "3" ) {c3++}
        else if ( first_digit == "4" ) {c4++}
        else if ( first_digit == "5" ) {c5++}
    }
    END {
        #if the a count is empty, print 0 instead of leaving it blank
        printf "2xx / 3xx ............. %d / %d\n", c2+0, c3+0
        printf "4xx / 5xx ............. %d / %d\n", c4+0, c5+0
    }' "$log"
}

data_sent() {
    awk '
        {sum += $10}
    END {
        mb = sum / 1048576
        printf "Data sent ............. %.1f MB\n", mb
    }' "$log"
}

top_pages(){
    echo "Top 5 pages"
    awk '{print $7}' "$log"| sort | uniq -c | sort -rn | head -5
}

top_ips(){
    echo "Top 5 IP addresses"
    awk '{print $1}' "$log" | sort | uniq -c | sort -rn | head -5
}

top_404_pages() {
    echo "Top 5 404 pages"
    awk '$9 == 404 {print $7}' "$log" | sort | uniq -c | sort -rn | head -5
}
echo "=========================================="
echo "Log report: $log"
echo "=========================================="

main() {
    total_requests
    unique_visitors
    status_codes
    data_sent

    echo ""
    top_pages
    echo ""
    top_ips
    echo ""
    top_404_pages
}

main "$@"
