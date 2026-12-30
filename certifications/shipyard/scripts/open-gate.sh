#!/bin/sh
# It takes a while on purpose: with `keep-prepared` it only happens once.
set -eu
echo "Pase $LEARNER_PASS para $LEARNER_CREW_SIZE personas"
echo "$LEARNER_CREW_SIZE" > /etc/turno
echo "puerta $VAR_GATE_CODE" > /etc/parte
date +%s%N > /etc/preparada
echo "Abierta con un pase de ${#LEARNER_PASS} letras" > /var/log/puerta.log
chmod 644 /etc/turno /etc/parte /etc/preparada /var/log/puerta.log
sleep 45
