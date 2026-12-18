ARG URL=https://github.com/koubayashi/BetterMoonDownloader/releases/download/v1.3.1/BetterMoonDownloader_1.3.1_amd64.deb

FROM alpine:3.24 AS bmd
ARG URL
RUN apk --no-cache add curl && \
    mkdir -p /defaults && \
    curl -# -L -o /defaults/bmd.deb ${JDOWNLOADER_URL}

FROM jlesage/baseimage-gui:ubuntu-22.04-v4
COPY --from=bmd /defaults/bmd.deb /tmp/bmd.deb
RUN apt-get update \
 && apt-get install -y --no-install-recommends /tmp/bmd.deb ca-certificates \
 && rm -rf /tmp/bmd.deb /var/lib/apt/lists/*
COPY start.sh /start.sh
RUN chmod +x /start.sh

RUN set-cont-env APP_NAME "BetterMoonDownloader"
