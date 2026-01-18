#!/bin/bash

# Claude Code VoiceMode Setup Script
# This script helps you set up VoiceMode for Claude Code

set -e

echo "================================"
echo "Claude Code VoiceMode Setup"
echo "================================"
echo ""

# Check if Claude Code is installed
if ! command -v claude &> /dev/null; then
    echo "❌ Claude Code is not installed!"
    echo "Please install Claude Code first:"
    echo "  https://claude.ai/code"
    exit 1
fi

echo "✅ Claude Code is installed"
echo ""

# Ask installation method
echo "Choose installation method:"
echo "  1) Plugin (Recommended - Easiest)"
echo "  2) MCP Server (Advanced)"
read -p "Enter choice (1 or 2): " choice

if [ "$choice" = "1" ]; then
    echo ""
    echo "📦 Installing VoiceMode Plugin..."

    # Add marketplace
    claude plugin marketplace add https://github.com/mbailey/claude-plugins

    # Install plugin
    claude plugin install voicemode@mbailey

    echo ""
    echo "✅ Plugin installed successfully!"

elif [ "$choice" = "2" ]; then
    echo ""
    echo "📦 Installing VoiceMode MCP Server..."

    # Check if uv is installed
    if ! command -v uvx &> /dev/null; then
        echo "Installing UV..."
        curl -LsSf https://astral.sh/uv/install.sh | sh
    fi

    # Install VoiceMode
    uvx voice-mode-install --yes

    # Add MCP server
    claude mcp add --scope user voicemode -- uvx --refresh voice-mode

    echo ""
    echo "✅ MCP server installed successfully!"

else
    echo "❌ Invalid choice"
    exit 1
fi

echo ""
echo "================================"
echo "OpenAI API Key Setup"
echo "================================"
echo ""

# Ask for OpenAI API key
read -p "Enter your OpenAI API key (sk-proj-...): " api_key

if [ -z "$api_key" ]; then
    echo "❌ API key is required!"
    echo "Get your API key from: https://platform.openai.com/api-keys"
    exit 1
fi

# Add to .env file
echo "OPENAI_API_KEY=$api_key" > .env

echo ""
echo "✅ API key saved to .env file"
echo ""

echo "================================"
echo "Installation Complete!"
echo "================================"
echo ""
echo "Start using VoiceMode:"
echo "  /voicemode:converse"
echo ""
echo "For more information:"
echo "  https://github.com/jmpark333/claudecode-voicemode"
echo ""
