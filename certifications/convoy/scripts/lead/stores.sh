#!/bin/sh
# It needs the internet and takes a while. With `keep-prepared`, it only happens once.
set -eu
export DEBIAN_FRONTEND=noninteractive
apt-get -qq -o Acquire::Retries=3 update
apt-get -qq -o Acquire::Retries=3 -o DPkg::Lock::Timeout=300 install -y lvm2 > /dev/null

# The name of a disk can change in each start, and its size does not.
disk=$(lsblk -dnbpo NAME,SIZE | awk '$2 == 1073741824 { print $1 }')
mkfs.ext4 -q -L stores "$disk"
mkdir -p /srv/stores
echo 'LABEL=stores /srv/stores ext4 defaults 0 2' >> /etc/fstab
systemctl daemon-reload
mount /srv/stores
echo "stores of the convoy $VAR_CONVOY_CODE" > /srv/stores/list.txt
date '+%F %T' > /etc/prepared
