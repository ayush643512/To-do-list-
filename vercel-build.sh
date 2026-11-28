#!/usr/bin/env bash
# Vercel build script for a Flutter project.
# Set the Vercel Root Directory to the folder containing pubspec.yaml.
set -euo pipefail

PROJECT_ROOT="$(pwd)"
FLUTTER_DIR="/tmp/flutter-sdk"

echo "==> Checking Flutter project"
if [[ ! -f "$PROJECT_ROOT/pubspec.yaml" ]]; then
  echo "ERROR: pubspec.yaml was not found in $(pwd)."
  echo "Set Vercel Root Directory to the Flutter project folder."
  exit 1
fi

echo "==> Installing Flutter stable SDK"
if [[ ! -x "$FLUTTER_DIR/bin/flutter" ]]; then
  rm -rf "$FLUTTER_DIR"
  git clone --depth 1 --branch stable https://github.com/flutter/flutter.git "$FLUTTER_DIR"
fi

export PATH="$FLUTTER_DIR/bin:$PATH"
flutter --version

echo "==> Enabling Flutter Web"
flutter config --enable-web

echo "==> Resolving Dart dependencies"
flutter pub get

echo "==> Building production web app"
flutter build web --release

if [[ ! -f "$PROJECT_ROOT/build/web/index.html" ]]; then
  echo "ERROR: Flutter build finished but build/web/index.html is missing."
  exit 1
fi

echo "==> Flutter Web build succeeded"
echo "Output directory: build/web"
ls -la "$PROJECT_ROOT/build/web"
