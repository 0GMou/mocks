#!/bin/sh
# Leaves the server giving addresses, with that of the first empty machine reserved, and iPXE at hand.
set -eu
export DEBIAN_FRONTEND=noninteractive
apt-get -qq update
apt-get -qq install -y dnsmasq ipxe > /dev/null
mkdir -p /srv/tftp
card=$(ip -o -4 address | awk -v own="$MACHINE_SERVER_ADDRESS/" 'index($4, own) { print $2 }')
row=${MACHINE_SERVER_ADDRESS%.*}
cat > /etc/dnsmasq.d/row.conf <<END
interface=$card
bind-dynamic
dhcp-range=$row.100,$row.150
dhcp-host=$MACHINE_BLANK1_MAC,$MACHINE_BLANK1_ADDRESS
END
systemctl enable dnsmasq
systemctl restart dnsmasq
