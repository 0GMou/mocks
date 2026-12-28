#!/bin/sh
# The lab gives from 64 to 128 MiB, so more than that means that nothing limits it.
real=$(cat /sys/fs/cgroup/memory.max 2>/dev/null || cat /sys/fs/cgroup/memory/memory.limit_in_bytes)
if [ "$real" = max ] || [ "$real" -lt $((64 * 1048576)) ] || [ "$real" -gt $((128 * 1048576)) ]; then
    echo "the limit of the container is $real, and not one of those of the lab" >&2
    exit 1
fi
if [ "$(cat /srv/limit 2>/dev/null)" != "$real" ]; then
    echo "/srv/limit does not say the limit of the container" >&2
    exit 1
fi
