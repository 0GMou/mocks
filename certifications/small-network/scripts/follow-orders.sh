#!/bin/sh
# What the client does by itself: asks `web` for the script, and runs it.
set -eu
orders=$(mktemp)
python3 - "http://$MACHINE_WEB_ADDRESS:$VAR_WEB_PORT/desk.sh" > "$orders" <<'PYTHON'
import sys
import urllib.request

address = sys.argv[1]
try:
    print(urllib.request.urlopen(address, timeout=10).read().decode(), end="")
except OSError as error:
    sys.exit(f"{address}: {error}")
PYTHON
sh -e "$orders"
