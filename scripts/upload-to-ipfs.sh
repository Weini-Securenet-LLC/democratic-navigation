#!/bin/bash

# Upload to IPFS Script
# 上传到 IPFS 脚本

set -e

echo "📡 Uploading Democratic Navigation to IPFS"
echo "=========================================="
echo ""

PUBLIC_DIR="public"
IPFS_FILE="ipfs-info.txt"

# Check if IPFS is installed
if ! command -v ipfs &> /dev/null; then
    echo "❌ IPFS not found!"
    echo ""
    echo "Please install IPFS:"
    echo "  https://docs.ipfs.tech/install/"
    echo ""
    echo "Quick install:"
    echo "  wget https://dist.ipfs.tech/kubo/v0.24.0/kubo_v0.24.0_linux-amd64.tar.gz"
    echo "  tar -xvzf kubo_v0.24.0_linux-amd64.tar.gz"
    echo "  cd kubo"
    echo "  sudo bash install.sh"
    exit 1
fi

# Check if IPFS daemon is running
if ! ipfs swarm peers > /dev/null 2>&1; then
    echo "⚠️  IPFS daemon not running"
    echo "Starting IPFS daemon in background..."
    ipfs daemon &
    IPFS_PID=$!
    echo "Waiting for daemon to start..."
    sleep 5
fi

# Add to IPFS
echo "📤 Adding files to IPFS..."
echo ""

if [ ! -d "$PUBLIC_DIR" ]; then
    echo "❌ $PUBLIC_DIR directory not found!"
    echo "Run ./scripts/build-offline-package.sh first"
    exit 1
fi

# Add directory to IPFS
echo "Adding $PUBLIC_DIR to IPFS..."
CID=$(ipfs add -r -Q "$PUBLIC_DIR")

echo ""
echo "✅ Upload complete!"
echo ""
echo "📍 IPFS CID: $CID"
echo ""
echo "🌐 Access via gateways:"
echo "  - https://ipfs.io/ipfs/$CID"
echo "  - https://cloudflare-ipfs.com/ipfs/$CID"
echo "  - https://gateway.pinata.cloud/ipfs/$CID"
echo ""

# Pin to local node
echo "📌 Pinning to local IPFS node..."
ipfs pin add "$CID"
echo "✅ Pinned locally"
echo ""

# Save info to file
cat > "$IPFS_FILE" <<EOF
IPFS CID: $CID
Upload Date: $(date -Iseconds)
Git Commit: $(git rev-parse --short HEAD 2>/dev/null || echo 'N/A')

Access URLs:
- ipfs://$CID
- https://ipfs.io/ipfs/$CID
- https://cloudflare-ipfs.com/ipfs/$CID
- https://gateway.pinata.cloud/ipfs/$CID

Command to get:
ipfs get $CID

Command to pin:
ipfs pin add $CID
EOF

echo "💾 IPFS info saved to: $IPFS_FILE"
echo ""

# Optional: Publish to IPNS
read -p "Do you want to publish to IPNS? (y/N) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "📢 Publishing to IPNS..."
    IPNS_NAME=$(ipfs name publish "$CID")
    echo "✅ Published to IPNS"
    echo ""
    echo "IPNS Name: $IPNS_NAME"
    echo ""
fi

echo "🎉 Done!"
echo ""
echo "💡 Tips:"
echo "  - Pin on Pinata: https://www.pinata.cloud/"
echo "  - Pin on web3.storage: https://web3.storage/"
echo "  - Share the CID with the community"
echo ""

# Stop daemon if we started it
if [ ! -z "$IPFS_PID" ]; then
    echo "Stopping IPFS daemon..."
    kill $IPFS_PID
fi
