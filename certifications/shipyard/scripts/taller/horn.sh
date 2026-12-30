#!/bin/sh
# A timer that nobody wants, and a door that nobody has turned on.
set -eu
units=/etc/systemd/system

cat > "$units/sirena.service" <<END
[Unit]
Description=Toca la sirena

[Service]
Type=oneshot
ExecStart=/bin/sh -c 'date +%%T >> /var/log/sirena.log'
END

cat > "$units/sirena.timer" <<END
[Unit]
Description=Toca la sirena cada diez segundos

[Timer]
OnActiveSec=1
OnUnitActiveSec=10
AccuracySec=1

[Install]
WantedBy=timers.target
END

cat > "$units/campana.socket" <<END
[Unit]
Description=Espera a que alguien llame a la campana

[Socket]
ListenStream=$VAR_BELL_PORT
Accept=yes

[Install]
WantedBy=sockets.target
END

cat > "$units/campana@.service" <<END
[Unit]
Description=Contesta a quien llama

[Service]
ExecStart=/bin/echo talan
StandardOutput=socket
END

systemctl daemon-reload
systemctl disable --now campana.socket
systemctl enable --now sirena.timer
