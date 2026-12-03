#!/bin/sh
# The base image runs this as the app user, with HOME=/config.
# --no-sandbox: Chromium's sandbox cannot start inside a container.
exec /opt/MarketApp/market-app --no-sandbox
