#!/bin/sh
# Leaves in the start of the machine a disk that nobody can find.
set -eu
mkdir -p /srv/archive
echo 'UUID=5b1c9a3e-0d5f-4c55-9c39-3f6f0e5d2a71 /srv/archive ext4 defaults,x-systemd.device-timeout=5s 0 2' >> /etc/fstab
