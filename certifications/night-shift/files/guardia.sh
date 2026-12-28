#!/bin/sh
awk '{ print $3 }' "$1" | sort | uniq -c | sort -rn | awk 'NR == 1 { print $2 }'
