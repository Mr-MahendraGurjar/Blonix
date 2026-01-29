#!/bin/bash

# Image Optimization Script for Blonix App
# This script converts PNG images to WebP format and optimizes them
# Requires: cwebp (from libwebp), pngquant, optipng

echo "🖼️  Starting image optimization for Blonix app..."

# Check if required tools are installed
if ! command -v cwebp &> /dev/null; then
    echo "⚠️  cwebp not found. Installing via Homebrew..."
    brew install webp
fi

if ! command -v pngquant &> /dev/null; then
    echo "⚠️  pngquant not found. Installing via Homebrew..."
    brew install pngquant
fi

# Navigate to assets directory
cd "$(dirname "$0")/assets/images" || exit

echo ""
echo "📊 Current image sizes:"
du -sh .

echo ""
echo "🔄 Converting large PNG images to WebP format..."
echo ""

# Convert large PNG files (>100KB) to WebP
for img in *.png; do
    if [ -f "$img" ]; then
        size=$(stat -f%z "$img" 2>/dev/null || stat -c%s "$img" 2>/dev/null)
        if [ "$size" -gt 102400 ]; then  # 100KB threshold
            webp_name="${img%.png}.webp"
            echo "Converting $img ($(numfmt --to=iec-i --suffix=B $size 2>/dev/null || echo $size bytes)) to WebP..."
            cwebp -q 85 -m 6 "$img" -o "$webp_name"
            
            # Compare sizes
            new_size=$(stat -f%z "$webp_name" 2>/dev/null || stat -c%s "$webp_name" 2>/dev/null)
            saved=$((size - new_size))
            echo "✅ Saved: $(numfmt --to=iec-i --suffix=B $saved 2>/dev/null || echo $saved bytes)"
            echo ""
        fi
    fi
done

echo ""
echo "🗜️  Optimizing remaining PNG files with pngquant..."
for img in *.png; do
    if [ -f "$img" ]; then
        echo "Optimizing $img..."
        pngquant --quality=65-80 --ext .png --force "$img" 2>/dev/null
    fi
done

echo ""
echo "✨ Optimization complete!"
echo ""
echo "📊 New image sizes:"
du -sh .

echo ""
echo "📝 Next steps:"
echo "1. Update your Flutter code to use .webp files instead of .png"
echo "2. Test the app to ensure images display correctly"
echo "3. Delete the original large PNG files if WebP versions work"
echo "4. Run 'flutter clean && flutter pub get'"
echo "5. Build a new release: 'flutter build apk --release --split-per-abi'"
