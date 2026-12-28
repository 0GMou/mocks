#!/bin/sh
# Each machine has its own end of the rope.
set -eu
case "$(hostname)" in
    tug) own=1 ;;
    *) own=2 ;;
esac
card=$(ls /sys/class/net | grep -v '^lo$' | head -n 1)
ip link set "$card" up
ip address add "10.66.0.$own/24" dev "$card"
