#!/bin/sh
# What the lab says has to be the card that the machine has.
if ! grep -qixF "$MACHINE_ASHORE_MAC" /sys/class/net/*/address; then
    echo "the lab says $MACHINE_ASHORE_MAC, and the cards of ashore are" $(cat /sys/class/net/*/address) >&2
    exit 1
fi
