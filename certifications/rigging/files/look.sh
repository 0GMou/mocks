#!/bin/sh
# Shows what the deck says.
exec bash -c 'cat < /dev/tcp/{{machine.deck.address}}/{{var.wire-port}}'
