#!/bin/sh
# What a step writes is only kept when it fails. So when the convoy could not sail, this gives back its
# record and then fails on purpose: it is the only way of seeing afterwards that it has run.
rm -f /etc/registro
if [ -e /etc/zarpado ]; then
  exit 0
fi
echo "El convoy no llegó a zarpar, y se ha devuelto su registro" >&2
exit 1
