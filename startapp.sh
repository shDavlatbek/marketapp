#!/bin/sh
# The base image runs this as the app user, with HOME=/config. Start the app in its home:
# the base image starts it in /etc/services.d/app, which the app user cannot write to.
cd "$HOME" || exit 1
# --no-sandbox: Chromium's sandbox cannot start inside a container.
# --disable-gpu: there is no GPU.
exec /opt/MarketApp/market-app --no-sandbox --disable-gpu
