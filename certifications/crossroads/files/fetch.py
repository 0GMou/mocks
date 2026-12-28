#!/usr/bin/env python3
"""Writes what a web page says: fetch http://10.0.0.1:8000/"""
import sys
import urllib.request

try:
    with urllib.request.urlopen(sys.argv[1], timeout=5) as page:
        sys.stdout.write(page.read().decode())
except IndexError:
    sys.exit("fetch: say an address, such as: fetch http://10.0.0.1:8000/")
except (OSError, ValueError) as error:
    sys.exit(f"fetch: {error}")
