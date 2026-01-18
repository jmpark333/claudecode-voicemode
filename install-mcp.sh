#!/bin/bash

# Install VoiceMode MCP Server for Claude Code

echo "Installing VoiceMode MCP Server..."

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
echo "Installation complete!"
echo ""
echo "Verify installation:"
claude mcp list | grep voicemode
echo ""
echo "Next steps:"
echo "  1. Set your OpenAI API key"
echo "  2. Run: /voicemode:converse"
