#!/bin/sh
# bond0 has the two cards, in the mode that is asked for, and both are on.
state=/proc/net/bonding/bond0
[ -r "$state" ] || { echo "There is no bond0"; exit 1; }
grep -q '^Bonding Mode: fault-tolerance (active-backup)' "$state" || { echo "The mode is not active-backup"; exit 1; }
strands=$(awk '/^Slave Interface:/ { inside = 1 } inside && /^MII Status: up/ { on++ } END { print on + 0 }' "$state")
[ "$strands" = 2 ] || { echo "Cards that work in bond0: $strands"; exit 1; }
