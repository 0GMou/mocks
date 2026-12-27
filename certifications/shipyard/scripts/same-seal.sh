#!/bin/sh
# It runs as the learner, who has to be the owner of the copy.
copy="$HOME/sello.txt"
if [ ! -O "$copy" ]; then
    echo "$copy no es de $(id -un)" >&2
    exit 1
fi
if [ "$(cat "$copy")" != "$VAR_SEAL" ]; then
    echo "$copy no dice lo que dice el sello" >&2
    exit 1
fi
