#!/bin/sh
if [ "$(cat /srv/door 2>/dev/null)" != "$VAR_WORD $VAR_FLOOR" ]; then
    echo "/srv/door does not say '$VAR_WORD $VAR_FLOOR'" >&2
    exit 1
fi
