#!/bin/sh
# Drop root before starting the app. Started as root (the default), this hands
# /config to PUID:PGID — so volumes written by root-run versions before 2.3.0
# keep working — then re-executes as that user. Started with `user:` set, it
# runs the command as given.
set -e
if [ "$(id -u)" = "0" ]; then
    PUID="${PUID:-1000}"
    PGID="${PGID:-1000}"
    dir="${CONFIG_DIR:-/config}"
    mkdir -p "$dir"
    chown -R "$PUID:$PGID" "$dir"
    exec su-exec "$PUID:$PGID" "$@"
fi
exec "$@"
