#!/bin/sh
# A script does not change: what is between the braces arrives as it is, and the values come apart.
set -eu
echo 'Cabo: {{var.rope}}' > /srv/plantillas/guion.txt
