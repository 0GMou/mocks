#!/bin/sh
# The second place is that of the systems with the first version of these groups.
set -eu
cat /sys/fs/cgroup/memory.max 2>/dev/null > /srv/limit ||
    cat /sys/fs/cgroup/memory/memory.limit_in_bytes > /srv/limit
