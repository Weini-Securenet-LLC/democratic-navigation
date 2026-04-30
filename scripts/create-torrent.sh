#!/bin/bash

# Create BitTorrent Script
# 创建种子文件脚本

set -e

echo "🌱 Creating BitTorrent Torrent for Democratic Navigation"
echo "========================================================"
echo ""

DIST_DIR="dist"
PUBLIC_DIR="public"
TORRENT_FILE="$DIST_DIR/democratic-navigation.torrent"

# Check if transmission-create is available
if ! command -v transmission-create &> /dev/null; then
    echo "❌ transmission-create not found!"
    echo ""
    echo "Please install transmission-cli:"
    echo "  Ubuntu/Debian: sudo apt install transmission-cli"
    echo "  macOS: brew install transmission-cli"
    echo "  Fedora: sudo dnf install transmission-cli"
    exit 1
fi

# Check if public directory exists
if [ ! -d "$PUBLIC_DIR" ]; then
    echo "❌ $PUBLIC_DIR directory not found!"
    echo "Run ./scripts/build-offline-package.sh first"
    exit 1
fi

# Create dist directory if not exists
mkdir -p "$DIST_DIR"

# Public trackers
TRACKERS=(
    "udp://tracker.opentrackr.org:1337/announce"
    "udp://tracker.openbittorrent.com:6969/announce"
    "udp://open.stealth.si:80/announce"
    "udp://tracker.torrent.eu.org:451/announce"
    "udp://open.demonii.com:1337/announce"
    "https://tracker.gbitt.info:443/announce"
)

# Build tracker arguments
TRACKER_ARGS=""
for tracker in "${TRACKERS[@]}"; do
    TRACKER_ARGS="$TRACKER_ARGS -t $tracker"
done

# Create torrent
echo "📦 Creating torrent file..."
echo "Source: $PUBLIC_DIR"
echo "Output: $TORRENT_FILE"
echo ""

transmission-create \
    -o "$TORRENT_FILE" \
    $TRACKER_ARGS \
    -c "Democratic Navigation - Offline Human Rights Archive
    
Powered by Project Nomad | Weini Securenet LLC
Website: https://democratic-navigation.com
GitHub: https://github.com/Weini-Securenet-LLC/democratic-navigation

This is an offline archive of human rights resources, independent media,
and tools for internet freedom. It can be used completely offline.

License: CC BY-SA 4.0
Build Date: $(date -Iseconds)" \
    "$PUBLIC_DIR"

echo ""
echo "✅ Torrent created successfully!"
echo ""

# Show torrent info
echo "📊 Torrent Information:"
echo "======================"
if command -v transmission-show &> /dev/null; then
    transmission-show "$TORRENT_FILE"
else
    ls -lh "$TORRENT_FILE"
fi
echo ""

# Calculate magnet link
echo "🧲 Generating magnet link..."
if command -v transmission-show &> /dev/null; then
    HASH=$(transmission-show "$TORRENT_FILE" | grep "Hash:" | awk '{print $2}')
    MAGNET="magnet:?xt=urn:btih:$HASH&dn=democratic-navigation"
    
    # Add trackers to magnet link
    for tracker in "${TRACKERS[@]}"; do
        MAGNET="$MAGNET&tr=$tracker"
    done
    
    echo ""
    echo "Magnet Link:"
    echo "$MAGNET"
    echo ""
    echo "$MAGNET" > "$DIST_DIR/magnet-link.txt"
    echo "💾 Magnet link saved to: $DIST_DIR/magnet-link.txt"
fi

echo ""
echo "🎉 Done!"
echo ""
echo "📝 Next steps:"
echo "  1. Start seeding:"
echo "     transmission-remote -a $TORRENT_FILE"
echo ""
echo "  2. Or use your favorite BitTorrent client:"
echo "     - qBittorrent"
echo "     - Transmission"
echo "     - Deluge"
echo ""
echo "  3. Share the torrent file or magnet link"
echo ""
echo "💡 Tips:"
echo "  - Keep seeding to help others download"
echo "  - Share on multiple platforms"
echo "  - Consider hosting a seed box"
echo ""
