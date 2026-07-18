#!/usr/bin/env bash
# ==============================================
# Peurma Theme - Quick Setup Script
# ==============================================
# Usage: bash setup.sh

set -e

echo ""
echo "🟢  ============================================"
echo "   Peurma Theme - Peurma بيورما"
echo "   Salla Twilight Theme Setup"
echo "   ============================================"
echo ""

# 1) Check Node.js
echo "🔍 Checking Node.js..."
if ! command -v node &> /dev/null; then
    echo "❌ Node.js is not installed."
    echo "   Please install Node.js v22.18.0 or >= 24.11.0 from https://nodejs.org"
    exit 1
fi
NODE_VERSION=$(node -v)
echo "✅ Node.js: $NODE_VERSION"

# 2) Check pnpm
echo "🔍 Checking pnpm..."
if ! command -v pnpm &> /dev/null; then
    echo "⚠️  pnpm not found. Installing pnpm globally..."
    npm install -g pnpm
fi
PNPM_VERSION=$(pnpm -v)
echo "✅ pnpm: $PNPM_VERSION"

# 3) Check Salla CLI
echo "🔍 Checking Salla CLI..."
if ! command -v salla &> /dev/null; then
    echo "⚠️  Salla CLI not found. Installing Salla CLI globally..."
    npm install -g @salla.sa/cli
fi
SALLA_VERSION=$(salla --version 2>/dev/null || echo "installed")
echo "✅ Salla CLI: $SALLA_VERSION"

# 4) Install dependencies
echo ""
echo "📦 Installing project dependencies..."
pnpm install

# 5) Build theme
echo ""
echo "🏗️  Building theme (development)..."
pnpm run development || echo "⚠️  Build failed. Please check the errors above."

# 6) Done
echo ""
echo "✨ ============================================"
echo "   Setup Complete! ✓"
echo "   ============================================"
echo ""
echo "📝 Next Steps:"
echo "   1. Run: salla login"
echo "   2. Run: pnpm run watch (to auto-rebuild on changes)"
echo "   3. Run: salla theme preview (to preview the theme)"
echo ""
echo "💡 Or open this folder in VSCode:"
echo "   code ."
echo ""
echo "🎉 Happy coding! - Peurma بيورما"
echo ""
