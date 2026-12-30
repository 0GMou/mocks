#!/bin/sh
real=$(hostname -I | tr ' ' '\n' | grep -E '^10[.]7[1-4][.]' | sort)
if [ "$(echo "$real" | wc -l)" -ne 4 ]; then
    echo "rose has these addresses of the lab, and not four:" $real >&2
    exit 1
fi
if [ "$(sort /srv/winds 2>/dev/null)" != "$real" ]; then
    echo "/srv/winds does not have the four addresses of rose" >&2
    exit 1
fi
