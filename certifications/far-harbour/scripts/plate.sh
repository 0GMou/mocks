#!/bin/sh
# It writes what the machine really has, as the learner does, and not what the application says.
set -eu
if command -v ip > /dev/null; then
    card=$(ip -4 -o address | awk -v own="$MACHINE_ASHORE_ADDRESS" 'index($4, own "/") == 1 { print $2 }')
else
    card=$(ls /sys/class/net | grep -v '^lo$' | head -n 1)
fi
{ echo "$MACHINE_ASHORE_ADDRESS"; cat "/sys/class/net/$card/address"; } > /srv/plate
