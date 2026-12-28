#!/bin/sh
# The service as the learner finds it: it listens in the old port, and nobody has enabled it.
set -eu
cat > "/etc/systemd/system/aviso-$VAR_SERVICE.service" <<END
[Unit]
Description=Aviso de $VAR_SERVICE

[Service]
ExecStart=/usr/local/bin/escucha tcp $VAR_OLD_PORT
DynamicUser=yes

[Install]
WantedBy=multi-user.target
END
systemctl daemon-reload
systemctl start "aviso-$VAR_SERVICE"
