#!/bin/bash

# Install VoiceMode Plugin for Claude Code

echo "Installing VoiceMode Plugin..."

# Add marketplace
claude plugin marketplace add https://github.com/mbailey/claude-plugins

# Install plugin
claude plugin install voicemode@mbailey

echo ""
echo "Installation complete!"
echo ""
echo "Next steps:"
echo "  1. Set your OpenAI API key in .env file"
echo "  2. Run: /voicemode:converse"
