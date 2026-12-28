#!/bin/sh
# The plate, the system and the application say the same of this machine.
[ -s /srv/plate ] || { echo "/srv/plate is empty, or it does not exist"; exit 1; }
set -- $(cat /srv/plate)
[ "$1" = "$(hostname)" ] || { echo "The system is called $(hostname), and the plate says $1"; exit 1; }
[ "$2" = "$MACHINE_FRONT_OFFICE_01_ADDRESS" ] || { echo "The plate says the address $2"; exit 1; }
ip -o -4 address show | grep -qF " $2/" || { echo "No card has the address $2"; exit 1; }
