#!/bin/sh
# It takes a while on purpose: where the lab can be kept, it only happens once.
set -eu
echo "$LEARNER_CREW_SIZE" > /etc/watch
date '+%F %T.%N' > /etc/opened
echo "Opened with a pass of ${#LEARNER_PASS} letters" > /var/log/gate.log
chmod 644 /etc/watch /etc/opened /var/log/gate.log
sleep 30
