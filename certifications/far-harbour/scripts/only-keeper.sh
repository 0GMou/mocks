#!/bin/sh
# It runs as the learner, who is not an administrator here.
if [ "$(id -un)" != keeper ] || [ ! -O "$HOME/answer.txt" ]; then
    echo "the answer is not of the one who is on watch, $(id -un)" >&2
    exit 1
fi
if sudo -n true 2>/dev/null; then
    echo "$(id -un) can administer tower" >&2
    exit 1
fi
