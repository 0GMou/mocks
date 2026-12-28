#!/bin/sh
# Only the administrator can read it. It says nothing when it fails, on purpose.
last=$(getent shadow "$VAR_HAND" | cut -d : -f 8)
[ "$last" = "$(($(date -u -d 2030-06-30 +%s) / 86400))" ]
