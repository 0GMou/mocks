#!/bin/sh
# The card that is written is the first one: it has both the hardware address and the address of the machine.
[ -s /srv/card ] || { echo "/srv/card is empty, or it does not exist"; exit 1; }
card=$(cat /srv/card)
found=$(cat "/sys/class/net/$card/address")
[ "$found" = "$MACHINE_FRONT_OFFICE_01_MAC" ] || { echo "The hardware address of $card is $found"; exit 1; }
ip -o -4 address show dev "$card" | grep -qF " $MACHINE_FRONT_OFFICE_01_ADDRESS/" ||
  { echo "$card does not have the address $MACHINE_FRONT_OFFICE_01_ADDRESS"; exit 1; }
