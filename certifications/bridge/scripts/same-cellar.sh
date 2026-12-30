#!/bin/sh
if [ ! -s /srv/sotano ]; then
    echo "/srv/sotano no está, o no dice nada" >&2
    exit 1
fi
if [ "$(tr -d '[:space:]' < /srv/sotano | sha256sum | cut -d ' ' -f 1)" != "$(cat /etc/sotano.sum)" ]; then
    echo "/srv/sotano no dice el identificador de la parte" >&2
    exit 1
fi
