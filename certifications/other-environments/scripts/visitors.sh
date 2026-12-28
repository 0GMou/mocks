#!/bin/sh
# It leaves in the folder of the learner a list with the word of today in one of its lines.
set -eu
for one in "$VAR_WORD" "$VAR_FLOOR" "$(id -un)"; do echo "visitor $one"; done > "$HOME/visitors.txt"
