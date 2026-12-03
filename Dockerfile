# MarketApp, the market.csgo.com desktop client, shown in the browser on port 5800.
FROM jlesage/baseimage-gui:debian-12-v4.15.1

# The .deb is not in Git: the workflow downloads it from the newest release into app/.
COPY app/*.deb /tmp/app/

# apt also installs what the package depends on. The extra libraries are ones Electron
# apps load without the package declaring them; DejaVu covers Cyrillic.
RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        /tmp/app/*.deb \
        libgbm1 libasound2 libdrm2 libxshmfence1 \
        fonts-dejavu-core ca-certificates \
    && rm -rf /var/lib/apt/lists/* /tmp/app

COPY --chmod=755 startapp.sh /startapp.sh

RUN set-cont-env APP_NAME "MarketApp"
