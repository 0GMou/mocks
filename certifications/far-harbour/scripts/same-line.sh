#!/bin/sh
ledger=/srv/ledger/today.txt
if [ ! -f "$ledger" ]; then
    echo "$ledger is not there" >&2
    exit 1
fi
if [ "$(cat "$ledger")" != "$VAR_SHIP $VAR_SEAL" ]; then
    echo "$ledger does not say the ship and the seal" >&2
    exit 1
fi
