#!/bin/sh
# Leaves the server ready to install the empty machine.
set -eu
export DEBIAN_FRONTEND=noninteractive
apt-get -qq update
apt-get -qq install -y dnsmasq curl > /dev/null
mkdir -p /srv/tftp
curl -sfL https://deb.debian.org/debian/dists/trixie/main/installer-amd64/current/images/netboot/netboot.tar.gz | tar -xz -C /srv/tftp
card=$(ip -o -4 address | awk -v own="$MACHINE_SERVER_ADDRESS/" 'index($4, own) { print $2 }')
cat > /etc/dnsmasq.d/rack.conf <<END
interface=$card
bind-interfaces
dhcp-range=$MACHINE_BLANK_ADDRESS,static
dhcp-host=$MACHINE_BLANK_MAC,$MACHINE_BLANK_ADDRESS
dhcp-option=option:router,$MACHINE_SERVER_ADDRESS
dhcp-option=option:dns-server,$MACHINE_SERVER_ADDRESS
dhcp-boot=debian-installer/amd64/bootnetx64.efi
# Without it the firmware does not tell the loader in which folder it was.
dhcp-no-override
enable-tftp
tftp-root=/srv/tftp
# What /etc/resolv.conf names is systemd-resolved, and dnsmasq does not ask this same computer.
resolv-file=/run/systemd/resolve/resolv.conf
END
systemctl enable dnsmasq
systemctl restart dnsmasq
