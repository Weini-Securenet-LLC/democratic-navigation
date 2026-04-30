#!/bin/bash

# Build Offline Package Script
# 构建离线包脚本

set -e

echo "🏗️  Building Democratic Navigation Offline Package"
echo "=================================================="
echo ""

# Configuration
BUILD_DIR="build"
DIST_DIR="dist"
PUBLIC_DIR="public"
VERSION=$(date +%Y.%m.%d)

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Clean previous builds
echo "🧹 Cleaning previous builds..."
rm -rf "$BUILD_DIR" "$DIST_DIR"
mkdir -p "$BUILD_DIR" "$DIST_DIR"

# Build static site with Hugo
if command -v hugo &> /dev/null; then
    echo -e "${BLUE}📦 Building static site with Hugo...${NC}"
    hugo --minify --destination "$PUBLIC_DIR"
    echo -e "${GREEN}✅ Hugo build complete${NC}"
else
    echo "⚠️  Hugo not found, skipping static site build"
    echo "   Install Hugo: https://gohugo.io/installation/"
fi

# Create full offline package (ZIP)
echo -e "${BLUE}📦 Creating full offline package...${NC}"
cd "$PUBLIC_DIR"
zip -r "../$DIST_DIR/democratic-navigation-v$VERSION-full.zip" . -q
cd ..
echo -e "${GREEN}✅ Full package created: democratic-navigation-v$VERSION-full.zip${NC}"

# Create single-file HTML version
echo -e "${BLUE}📄 Creating single-file HTML version...${NC}"
if [ -f "$PUBLIC_DIR/index.html" ]; then
    # This is a simplified version - in production, use tools like inline-source
    cp "$PUBLIC_DIR/index.html" "$DIST_DIR/democratic-navigation-v$VERSION.html"
    echo -e "${GREEN}✅ Single-file HTML created${NC}"
else
    echo "⚠️  No index.html found, skipping single-file build"
fi

# Generate checksums
echo -e "${BLUE}🔐 Generating checksums...${NC}"
cd "$DIST_DIR"
sha256sum * > SHA256SUMS
echo -e "${GREEN}✅ Checksums generated${NC}"
cd ..

# Create version manifest
echo -e "${BLUE}📝 Creating version manifest...${NC}"
cat > "$DIST_DIR/version.json" <<EOF
{
  "version": "$VERSION",
  "build_date": "$(date -Iseconds)",
  "git_commit": "$(git rev-parse --short HEAD 2>/dev/null || echo 'N/A')",
  "packages": {
    "full": "democratic-navigation-v$VERSION-full.zip",
    "singleFile": "democratic-navigation-v$VERSION.html"
  },
  "mirrors": [
    "https://democratic-navigation.com",
    "https://weini-securenet-llc.github.io/democratic-navigation",
    "https://democratic-navigation.netlify.app"
  ]
}
EOF
echo -e "${GREEN}✅ Version manifest created${NC}"

# Summary
echo ""
echo "=================================================="
echo -e "${GREEN}🎉 Build Complete!${NC}"
echo "=================================================="
echo ""
echo "📦 Generated files:"
ls -lh "$DIST_DIR"
echo ""
echo "💾 Total package size:"
du -sh "$DIST_DIR"
echo ""
echo "📍 Output directory: $DIST_DIR/"
echo ""
echo "🚀 Next steps:"
echo "  1. Test the offline package"
echo "  2. Upload to IPFS: ./scripts/upload-to-ipfs.sh"
echo "  3. Create torrent: ./scripts/create-torrent.sh"
echo "  4. Create GitHub Release"
echo ""
