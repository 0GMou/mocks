#!/bin/sh
# Asks boat1 for the order and runs it. Without an order there is nothing to run.
order=$(fetch "http://$MACHINE_BOAT1_ADDRESS:8000/anchor.sh") || exit 1
printf '%s\n' "$order" | sh
