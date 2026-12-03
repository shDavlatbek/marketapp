# MarketApp, the market.csgo.com desktop client, shown in the browser on port 5800.
FROM jlesage/baseimage-gui:debian-12-v4.15.1

# The .deb is not in Git: the workflow downloads it from the newest release into app/.
COPY app/*.deb /tmp/app/

# apt also installs what the package depends on. The extra libraries are ones Electron
# apps load without the package declaring them; DejaVu covers Cyrillic. Without
# libx11-xcb1, which Chromium loads only at run time, the app crashes on start (SIGTRAP).
# systemd comes in with the dependencies, and its install script writes to /var/log, which
# the base image links to /config/log; that folder exists only at run time.
RUN mkdir -p /config/log \
    && apt-get update \
    && apt-get install -y --no-install-recommends \
        /tmp/app/*.deb \
        libx11-xcb1 libgbm1 libasound2 libdrm2 libxshmfence1 \
        fonts-dejavu-core ca-certificates \
    && rm -rf /var/lib/apt/lists/* /tmp/app /config/log

COPY --chmod=755 startapp.sh /startapp.sh
COPY --chmod=755 machine-id.sh /etc/cont-init.d/56-machine-id.sh

RUN set-cont-env APP_NAME "MarketApp"
