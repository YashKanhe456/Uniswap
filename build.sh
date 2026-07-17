#!/bin/bash

# Vercel deployment script for Flutter Web
echo "Starting Flutter Web build..."

# Clone flutter if it doesn't exist
if [ -d "flutter" ]; then
  echo "Flutter already installed."
else
  echo "Cloning Flutter..."
  git clone https://github.com/flutter/flutter.git -b stable
fi

# Add flutter to path
export PATH="$PATH:`pwd`/flutter/bin"

# Build web release
echo "Building web project..."
flutter build web --release

echo "Build completed!"
