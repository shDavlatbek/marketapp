#!/bin/sh
# The base image runs this as the app user, with HOME=/config.
# --no-sandbox: Chromium's sandbox cannot start inside a container.
# --disable-gpu: there is no GPU, and without the flag the app crashes on start (SIGTRAP).
exec /opt/MarketApp/market-app --no-sandbox --disable-gpu
