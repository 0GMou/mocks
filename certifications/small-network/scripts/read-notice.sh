#!/bin/sh
# Reads the notice by its name, as a visitor would.
exec python3 - "http://$VAR_HOST:$VAR_WEB_PORT/notice.txt" "$VAR_CODE" <<'PYTHON'
import sys
import urllib.request

address, code = sys.argv[1:]
try:
    content = urllib.request.urlopen(address, timeout=5).read().decode()
except OSError as error:
    sys.exit(f"{address}: {error}")
if content != f"Notice {code}\n":
    sys.exit(f"{address} says {content!r}")
PYTHON
