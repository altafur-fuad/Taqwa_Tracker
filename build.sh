#!/bin/bash
set -e

# Clone Flutter SDK if not cached
if [ ! -d "flutter" ]; then
  echo "Cloning Flutter SDK (stable)..."
  git clone https://github.com/flutter/flutter.git -b stable --depth 1
fi

# Add Flutter to PATH
export PATH="$PATH:$(pwd)/flutter/bin"

echo "Flutter Doctor check..."
flutter doctor

echo "Installing pub packages..."
flutter pub get

echo "Building Web distribution..."
flutter build web

# Copy APK file into build/web for download link
if [ -f "web/taqwa_tracker.apk" ]; then
  cp web/taqwa_tracker.apk build/web/taqwa_tracker.apk
elif [ -f "assets/taqwa_tracker.apk" ]; then
  cp assets/taqwa_tracker.apk build/web/taqwa_tracker.apk
fi

echo "Flutter Web build complete!"
