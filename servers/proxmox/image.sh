#!/bin/sh
# Makes the image of the server, which takes minutes, only if this version of its file has none yet. It says its
# name.
set -eu
here=$(dirname "$0")
image=proxmox-server:$(sha256sum "$here/Dockerfile" | cut -c 1-16)
docker image inspect "$image" > /dev/null 2>&1 || docker build --quiet --tag "$image" "$here" >&2
echo "$image"
