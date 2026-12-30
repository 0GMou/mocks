#!/bin/sh
# Makes the certificate of the safe and turns on the pages. A container has no services, so there they are only
# a program that goes on.
set -e
openssl req -x509 -newkey rsa:2048 -nodes -days 30 -subj /CN=inn -keyout /etc/ssl/inn.key -out /etc/ssl/inn.crt 2> /dev/null
if [ -d /run/systemd/system ]; then
  systemctl daemon-reload
  systemctl -q enable --now inn
else
  setsid python3 /usr/local/bin/inn /etc/inn.toml > /dev/null 2>&1 < /dev/null &
fi
