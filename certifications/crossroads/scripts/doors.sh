#!/bin/sh
# Four lines, one for each network of the lab and in the same order: the name of the card and its address. The
# cards are also in that order in the system.
fail() { echo "$*"; exit 1; }

[ "$(grep -c . /srv/doors 2> /dev/null)" = 4 ] || fail "/srv/doors does not have four lines"
[ "$VAR_NORTH" != "$VAR_SOUTH" ] || fail "north and south are the same network"
last=0
line=0
for expected in "$MACHINE_ROUTER_ADDRESS" "$VAR_NORTH_DOOR" "$VAR_SOUTH_DOOR" 10.95.0.1; do
  line=$((line + 1))
  set -- $(grep . /srv/doors | sed -n "${line}p")
  [ "$2" = "$expected" ] || fail "The line $line says the address $2"
  ip -o -4 address show dev "$1" | grep -qF " $2/24 " || fail "$1 does not have the address $2"
  index=$(cat "/sys/class/net/$1/ifindex")
  [ "$index" -gt "$last" ] || fail "$1 goes before the card of the previous line"
  last=$index
done
