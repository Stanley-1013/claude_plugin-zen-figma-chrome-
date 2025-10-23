#!/bin/bash

# Essential MCP Bundle - Installation Script
# Author: Han
# Version: 1.0.0

set -e

PLUGIN_NAME="essential-mcp-bundle"
PLUGIN_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLAUDE_PLUGINS_DIR="${HOME}/.config/claude-code/plugins"

echo "🚀 Installing Essential MCP Bundle..."
echo "================================================"

# Create plugins directory if it doesn't exist
if [ ! -d "$CLAUDE_PLUGINS_DIR" ]; then
    echo "📁 Creating Claude Code plugins directory..."
    mkdir -p "$CLAUDE_PLUGINS_DIR"
fi

# Check if plugin already exists
if [ -L "$CLAUDE_PLUGINS_DIR/$PLUGIN_NAME" ] || [ -d "$CLAUDE_PLUGINS_DIR/$PLUGIN_NAME" ]; then
    echo "⚠️  Plugin already exists. Removing old installation..."
    rm -rf "$CLAUDE_PLUGINS_DIR/$PLUGIN_NAME"
fi

# Create symbolic link
echo "🔗 Creating symbolic link..."
ln -s "$PLUGIN_DIR" "$CLAUDE_PLUGINS_DIR/$PLUGIN_NAME"

echo ""
echo "✅ Installation complete!"
echo "================================================"
echo ""
echo "📋 Next steps:"
echo ""
echo "1. Set environment variable (if Zen MCP is not at default location):"
echo "   export ZEN_MCP_SERVER_PATH=\"/your/path/to/zen-mcp-server/server.py\""
echo ""
echo "2. Make sure Figma Desktop app is running for Figma Dev Mode"
echo ""
echo "3. Restart Claude Code to load the plugin"
echo ""
echo "4. Verify installation by checking available MCP tools"
echo ""
echo "📖 For more information, see README.md"
echo ""
