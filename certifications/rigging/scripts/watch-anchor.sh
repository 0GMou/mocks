#!/bin/sh
# It lasts longer than the minute that a check has when it does not say anything else.
look() {
    if [ "$(cat /srv/ancla 2> /dev/null)" != echada ]; then
        echo "/srv/ancla no dice: echada" >&2
        exit 1
    fi
}
look
sleep 70
look
