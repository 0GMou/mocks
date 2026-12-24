#!/bin/sh
# Writes the original notice, with the code of this scenario.
set -e
mkdir -p /srv/storage
printf 'Notice %s\n' "$VAR_CODE" > /srv/storage/notice.txt
