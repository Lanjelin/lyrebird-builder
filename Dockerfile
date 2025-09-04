FROM golang:alpine

RUN apk add --no-cache git upx

ENV PUID= PGID= COMPRESS=0 LYREBIRD_TAG=lyrebird-0.6.1

RUN mkdir -p /export /build

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

VOLUME ["/export"]
ENTRYPOINT ["/entrypoint.sh"]
