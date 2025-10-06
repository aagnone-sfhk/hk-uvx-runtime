#!/usr/bin/env bash
# Test script for the uvx buildpack

set -e

echo "==> Testing uvx buildpack"
echo ""

# Create temporary directories
BUILD_DIR=$(mktemp -d)
CACHE_DIR=$(mktemp -d)
ENV_DIR=$(mktemp -d)

echo "Build dir: $BUILD_DIR"
echo "Cache dir: $CACHE_DIR"
echo "Env dir: $ENV_DIR"
echo ""

# Get the directory where this script is located
BUILDPACK_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

# Test detect
echo "==> Running bin/detect"
if "$BUILDPACK_DIR/bin/detect" "$BUILD_DIR"; then
  echo "✓ Detection passed"
else
  echo "✗ Detection failed"
  exit 1
fi
echo ""

# Test compile
echo "==> Running bin/compile"
if "$BUILDPACK_DIR/bin/compile" "$BUILD_DIR" "$CACHE_DIR" "$ENV_DIR"; then
  echo "✓ Compilation passed"
else
  echo "✗ Compilation failed"
  exit 1
fi
echo ""

# Test that uv was installed
echo "==> Verifying uv installation"
if [ -f "$BUILD_DIR/.heroku/uv/uv" ]; then
  UV_VERSION=$("$BUILD_DIR/.heroku/uv/uv" --version)
  echo "✓ uv installed: $UV_VERSION"
else
  echo "✗ uv binary not found at $BUILD_DIR/.heroku/uv/uv"
  exit 1
fi

if [ -f "$BUILD_DIR/.heroku/uv/uvx" ]; then
  echo "✓ uvx binary found"
else
  echo "✗ uvx binary not found"
  exit 1
fi
echo ""

# Test that .profile.d script was created
echo "==> Verifying .profile.d script"
if [ -f "$BUILD_DIR/.profile.d/uvx.sh" ]; then
  echo "✓ .profile.d/uvx.sh created"
  echo "   Contents:"
  cat "$BUILD_DIR/.profile.d/uvx.sh" | sed 's/^/   /'
else
  echo "✗ .profile.d/uvx.sh not found"
  exit 1
fi
echo ""

# Test bin/release
echo "==> Running bin/release"
"$BUILDPACK_DIR/bin/release" "$BUILD_DIR"
echo ""

# Test cached build
echo "==> Testing cached build"
BUILD_DIR2=$(mktemp -d)
if "$BUILDPACK_DIR/bin/compile" "$BUILD_DIR2" "$CACHE_DIR" "$ENV_DIR"; then
  echo "✓ Cached compilation passed"
else
  echo "✗ Cached compilation failed"
  exit 1
fi
echo ""

# Cleanup
rm -rf "$BUILD_DIR" "$BUILD_DIR2" "$CACHE_DIR" "$ENV_DIR"

echo "==> All tests passed! ✓"

