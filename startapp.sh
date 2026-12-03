#!/bin/sh
# The base image runs this as the app user, with HOME=/config, from /etc/services.d/app.
# The app crashes (SIGTRAP) a second after start when its working directory is not
# writable, so start it from its home.
cd "$HOME" || exit 1
# --no-sandbox: Chromium's sandbox cannot start inside a container.
# --disable-gpu: there is no GPU.
exec /opt/MarketApp/market-app --no-sandbox --disable-gpu
