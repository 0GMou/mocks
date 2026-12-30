#!/bin/sh
# From the partition of the system to the disk that it is in.
real=$(lsblk -lnsbo TYPE,SIZE "$(findmnt -no SOURCE /)" | awk '$1 == "disk" { print int($2 / 1073741824) }')
if [ -z "$real" ] || [ "$real" -lt 4 ]; then
    echo "the disk has ${real:-an unknown number of} GiB, and the lab asks for 4" >&2
    exit 1
fi
if [ "$(cat /srv/disk 2>/dev/null | tr -d ' G')" != "$real" ]; then
    echo "/srv/disk does not say the size of the disk" >&2
    exit 1
fi
