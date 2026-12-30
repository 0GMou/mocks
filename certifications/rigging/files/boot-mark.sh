#!/bin/sh
# Something that is another each time that the machine starts, also if it is a container.
cat /proc/sys/kernel/random/boot_id
cut -d ' ' -f 22 /proc/1/stat
