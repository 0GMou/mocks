#!/bin/sh
# It leaves in the folder of the learner who has run it and what it has received.
set -eu
printf 'who %s\nship %s\ndepot %s\n' "$(id -un)" "$VAR_SHIP" "$MACHINE_DEPOT_ADDRESS" > "$HOME/arrival.txt"
