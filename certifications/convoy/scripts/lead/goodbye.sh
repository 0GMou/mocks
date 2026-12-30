#!/bin/sh
# It gives time to read who has left before.
sleep 2
echo "$(date +%T) lead says goodbye to $VAR_CONVOY_CODE" >> /var/log/convoy.log
