#!/bin/sh
# Both paths come from whoever reuses the check.
if ! cmp -s "$PARAM_SOURCE" "$PARAM_COPY_PATH"; then
    echo "$PARAM_COPY_PATH no es una copia de $PARAM_SOURCE" >&2
    exit 1
fi
