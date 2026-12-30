#!/bin/sh
list="/srv/muelles/$VAR_BERTH/lista.txt"
if [ "$(cat "$list" 2> /dev/null)" != "$VAR_BERTH" ]; then
    echo "$list no dice: $VAR_BERTH" >&2
    exit 1
fi
