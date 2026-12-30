#!/bin/sh
# The card that is written is the first one of the system and of the lab, and it has the address of its cable.
fail() { echo "$*"; exit 1; }

[ -s /srv/first ] || fail "/srv/first is empty, or it does not exist"
card=$(cat /srv/first)
index=$(cat "/sys/class/net/$card/ifindex") || fail "There is no card called $card"
for other in /sys/class/net/*; do
  [ "${other##*/}" = lo ] || [ ! -d "$other" ] || [ "$(cat "$other/ifindex")" -ge "$index" ] ||
    fail "${other##*/} goes before $card"
done
[ "$(cat "/sys/class/net/$card/address")" = "$MACHINE_MIDDLE_MAC" ] || fail "$card is not the first card of the lab"
ip -o -4 address show dev "$card" | grep -qF ' 10.98.1.1/24 ' || fail "$card does not have the address 10.98.1.1/24"
