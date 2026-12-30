#!/bin/sh
set -eu
mkdir -p /srv/sirena
start() {
    # Each one writes its own number, and goes on when this ends.
    setsid sh -c 'echo $$ > "/srv/sirena/$1.pid"; exec sirena "$2" "$3"' sh "$@" > /dev/null 2>&1 < /dev/null &
}
start sirena escucha "$VAR_SIREN_PORT"
start gaviota llama "$VAR_SIREN_PORT"
sleep 1
