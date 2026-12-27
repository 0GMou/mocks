#!/bin/sh
# What each dock does by itself: asks the crane for the script, and runs it.
set -eu
order=$(mktemp)
curl -sf --retry 10 --retry-connrefused -o "$order" "http://$MACHINE_CRANE_ADDRESS:8000/amarrar.sh"
sh -e "$order"
