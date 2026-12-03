#!/bin/sh
# Runs as root when the container starts. The image comes with a machine id of its own, so
# every new image would look like a new computer to the app and to Steam. Keep one id on
# the volume instead, for as long as the volume lives.
set -eu
if [ ! -s /config/machine-id ]; then
    cat /proc/sys/kernel/random/uuid | tr -d '-' > /config/machine-id
fi
cp /config/machine-id /etc/machine-id
cp /config/machine-id /var/lib/dbus/machine-id
