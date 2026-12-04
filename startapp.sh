#!/bin/sh
# The base image runs this as the app user, with HOME=/config. Start the app in its home:
# the base image starts it in /etc/services.d/app, which the app user cannot write to.
cd "$HOME" || exit 1
# No core dumps: they would land in /config, on the volume, at about 80 MB per crash.
ulimit -c 0
# Where maFiles are uploaded with the web file manager (see k8s/deployment.yaml).
mkdir -p "$HOME/mafiles"
# --no-sandbox: Chromium's sandbox cannot start inside a container.
# --disable-gpu: there is no GPU.
exec /opt/MarketApp/market-app --no-sandbox --disable-gpu
