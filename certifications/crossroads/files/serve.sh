#!/bin/sh
# Leaves the files of a folder published, also after a restart:
#   serve PORT FOLDER [ADDRESS]
#   serve stop PORT
set -eu

fail() { echo "serve: $*" >&2; exit 1; }

# A container has no services, so there it is only a program that goes on.
has_services() { [ -d /run/systemd/system ]; }

stop() {
  if has_services; then
    systemctl -q disable --now "serve-$1" 2> /dev/null || true
    rm -f "/etc/systemd/system/serve-$1.service"
    systemctl daemon-reload
  elif [ -f "/run/serve-$1" ]; then
    kill "$(cat "/run/serve-$1")" 2> /dev/null || true
    rm -f "/run/serve-$1"
    sleep 1
  fi
}

[ "$(id -u)" = 0 ] || fail "write sudo before"
case "$*" in "stop "*) stop "$2"; exit ;; esac
[ $# -ge 2 ] || fail "say a port and a folder, such as: serve 8000 /srv/board"
port=$1 address=${3:-0.0.0.0}
case $port in *[!0-9]* | '') fail "$port is not a port" ;; esac
folder=$(cd "$2" 2> /dev/null && pwd) || fail "$2 is not a folder"

stop "$port"
if has_services; then
  cat > "/etc/systemd/system/serve-$port.service" <<UNIT
[Unit]
Description=$folder in the port $port
StartLimitIntervalSec=0

[Service]
ExecStart=/usr/bin/env python3 -m http.server $port --bind $address --directory "$folder"
# Its address may not be there yet when the machine starts.
Restart=on-failure
RestartSec=1

[Install]
WantedBy=multi-user.target
UNIT
  systemctl daemon-reload
  systemctl -q enable --now "serve-$port"
else
  setsid python3 -m http.server "$port" --bind "$address" --directory "$folder" > /dev/null 2>&1 < /dev/null &
  echo $! > "/run/serve-$port"
fi

sleep 2
if has_services; then systemctl -q is-active "serve-$port"; else kill -0 "$!" 2> /dev/null; fi ||
  fail "nothing can be published in the port $port of $address"
echo "$folder is published in the port $port of $address"
