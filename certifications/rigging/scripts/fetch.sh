#!/bin/sh
# Leaves in /tmp/pedido what the deck says. It can be about to begin.
set -eu
left=10
until bash -c "cat < /dev/tcp/$MACHINE_DECK_ADDRESS/$VAR_RIG_PORT" > /tmp/pedido 2> /dev/null; do
    left=$((left - 1))
    if [ "$left" = 0 ]; then
        echo "deck no contesta en el puerto $VAR_RIG_PORT" >&2
        exit 1
    fi
    sleep 1
done
