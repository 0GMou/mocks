#!/bin/sh
# From now on this ship asks the other one for the course, also after a restart.
set -eu
echo "LEAD=http://$MACHINE_LEAD_ADDRESS:$VAR_COURSE_PORT" > /etc/follow.conf

cat > /usr/local/bin/follow <<'END'
#!/bin/sh
while :; do
    curl -sf -m 5 -o /run/follow/new "$LEAD/course" && mv /run/follow/new /run/follow/course
    sleep 5
done
END
chmod 755 /usr/local/bin/follow

cat > /etc/systemd/system/follow.service <<'END'
[Unit]
Description=Follows the ship that goes first

[Service]
EnvironmentFile=/etc/follow.conf
ExecStart=/usr/local/bin/follow
RuntimeDirectory=follow

[Install]
WantedBy=multi-user.target
END
systemctl daemon-reload
systemctl enable follow
