#!/bin/sh
if [ "$(cat "$HOME/watch.txt" 2>/dev/null)" != "$(cat /etc/watch)" ]; then
    echo "watch.txt does not say what /etc/watch does" >&2
    exit 1
fi
if sudo -n true 2>/dev/null; then
    echo "$(id -un) can administer booth" >&2
    exit 1
fi
