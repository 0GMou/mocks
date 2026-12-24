#!/bin/sh
# Reads the notice by its name, as a visitor would.
exec python3 - "http://$VAR_HOST:$VAR_WEB_PORT/notice.txt" "$VAR_CODE" <<'PYTHON'
import sys
import urllib.request

address, code = sys.argv[1:]
content = urllib.request.urlopen(address, timeout=5).read().decode()
sys.exit(content != f"Notice {code}\n")
PYTHON
