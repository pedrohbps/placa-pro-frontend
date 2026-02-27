#!/bin/bash
# Create placeholder PWA icons using ImageMagick (if available) or simple text files

# Check if ImageMagick is available
if command -v convert &> /dev/null; then
    # Create 192x192 icon
    convert -size 192x192 xc:#4A90E2 -gravity center -pointsize 48 -fill white -annotate +0+0 "PP" public/pwa-192x192.png
    # Create 512x512 icon
    convert -size 512x512 xc:#4A90E2 -gravity center -pointsize 128 -fill white -annotate +0+0 "PP" public/pwa-512x512.png
    echo "PWA icons created with ImageMagick"
else
    # Create placeholder text files (will be replaced with actual images later)
    echo "Placeholder for 192x192 PWA icon - Replace with actual image" > public/pwa-192x192.png
    echo "Placeholder for 512x512 PWA icon - Replace with actual image" > public/pwa-512x512.png
    echo "PWA icon placeholders created (ImageMagick not available - replace with actual images)"
fi

# Create apple-touch-icon placeholder
if command -v convert &> /dev/null; then
    convert -size 180x180 xc:#4A90E2 -gravity center -pointsize 48 -fill white -annotate +0+0 "PP" public/apple-touch-icon.png
else
    echo "Placeholder for Apple touch icon - Replace with actual image" > public/apple-touch-icon.png
fi

# Create robots.txt
cat > public/robots.txt << 'ROBOTS'
User-agent: *
Allow: /
ROBOTS

echo "Setup complete!"
