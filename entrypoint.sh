#!/bin/sh
set -e

# Define supported components
COMPRESS="${COMPRESS:-1}"
LYREBIRD_TAG="${LYREBIRD_TAG:-lyrebird-0.6.1}"

# Git Clone (suppress output except errors)
echo "🔄 Cloning lyrebird repo..."
cd /build
git clone --depth=1 https://gitlab.torproject.org/tpo/anti-censorship/pluggable-transports/lyrebird.git >/dev/null 2>&1

# Git checkout (suppress output except errors)
cd /build/lyrebird
echo "📌  Fetching tag $LYREBIRD_TAG..."
git fetch --depth=1 origin tag $LYREBIRD_TAG >/dev/null 2>&1
git checkout "tags/$LYREBIRD_TAG" -b "build-$LYREBIRD_TAG" >/dev/null 2>&1
echo
echo "🛠️  Buildin glyrebird $LYREBIRD_TAG"
echo "📦  Compression is: $([ "$COMPRESS" = "1" ] && echo "ENABLED" || echo "DISABLED")"
echo
cd "/build/lyrebird"
CGO_ENABLED=0 go build -ldflags="-X main.lyrebirdVersion=$LYREBIRD_TAG -s -w" ./cmd/lyrebird

if [ "$COMPRESS" = "1" ]; then
  echo "📦 Compressing..."
  upx --best --lzma -qq "/build/lyrebird/lyrebird" >/dev/null 2>&1
fi

echo "📤 Copying to /export/lyrebird"
cp "/build/lyrebird/lyrebird" "/export/lyrebird"

if [ -n "$PUID" ] && [ -n "$PGID" ]; then
  chown "$PUID:$PGID" "/export/lyrebird"
fi
echo
echo "🎉 lyrebird binary is available in /export"
