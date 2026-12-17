#!/bin/bash
# Build and install Otrona's modded ristretto (fit to width, scroll/space/arrow panning).
# Goes to /usr/local, which apt never touches, so upgrades cannot replace it.
# Run as your normal user: bash install.sh
set -euo pipefail

REPO=https://github.com/Otrona/ristretto-scroll-mod
SRC="${XDG_CACHE_HOME:-$HOME/.cache}/ristretto-scroll-mod"
SUDO=sudo
[ "$(id -u)" -eq 0 ] && SUDO=

echo "== 1/4 Build tools"
$SUDO apt-get update
$SUDO apt-get install -y git meson ninja-build gcc pkg-config gettext \
    libglib2.0-dev libgtk-3-dev libexif-dev libmagic-dev libx11-dev \
    libxfce4ui-2-dev libxfce4util-dev libxfconf-0-dev libexo-2-dev \
    libxfce4windowing-0-dev

echo "== 2/4 Source"
if [ -d "$SRC/.git" ]; then
    git -C "$SRC" pull --ff-only
else
    git clone "$REPO" "$SRC"
fi

echo "== 3/4 Build"
rm -rf "$SRC/build"
meson setup "$SRC/build" "$SRC" --prefix=/usr/local --buildtype=release
meson compile -C "$SRC/build"

echo "== 4/4 Install"
$SUDO meson install -C "$SRC/build" --no-rebuild

# A saved "Normal Size" or "Zoom Fit" default overrides fit-to-width: go back to Smart Zoom.
zoom=$(xfconf-query -c ristretto -p /image/default-zoom 2>/dev/null || true)
echo "Saved default zoom: ${zoom:-none}"
if [ -n "$zoom" ] && [ "$zoom" != -2 ]; then
    xfconf-query -c ristretto -p /image/default-zoom -s -2
    echo "Changed it to Smart Zoom (fit to width)."
fi

hash -r
echo
echo "ristretto now runs from: $(command -v ristretto)"
if [ "$(command -v ristretto)" = /usr/local/bin/ristretto ]; then
    echo "OK. Close any open ristretto window, then open an image."
else
    echo "WARNING: another ristretto comes first in PATH, so the mod will not be used."
fi
