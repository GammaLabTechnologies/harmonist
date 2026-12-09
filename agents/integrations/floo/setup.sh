#!/usr/bin/env bash
#
# setup.sh -- Check your MCP client config for the Floo MCP server.
#
# Usage:
#   ./integrations/floo/setup.sh

set -euo pipefail

echo "Floo Integration Setup"
echo "======================"
echo ""
echo "Floo is a remote MCP server (Streamable HTTP). Nothing to install."
echo "Endpoint: https://api.getfloo.com/mcp"
echo "Docs: https://getfloo.com/docs/guides/mcp"
echo ""

if [ -z "${FLOO_KEY:-}" ]; then
  echo "FLOO_KEY is not set."
  echo "Set it to your Floo API key before starting your MCP client:"
  echo ""
  echo "  export FLOO_KEY=<your-floo-api-key>"
  echo ""
  echo "OAuth sign-in is also supported where your MCP client supports it."
  echo ""
else
  echo "FLOO_KEY is set."
  echo ""
fi

# Check if an MCP client config exists in common locations
CONFIG_FOUND=false

if [ -f "$HOME/.config/claude/mcp.json" ]; then
  echo "Found MCP config at ~/.config/claude/mcp.json"
  CONFIG_FOUND=true
fi

if [ -f "$HOME/.cursor/mcp.json" ]; then
  echo "Found MCP config at ~/.cursor/mcp.json"
  CONFIG_FOUND=true
fi

if [ -f ".mcp.json" ]; then
  echo "Found MCP config at .mcp.json"
  CONFIG_FOUND=true
fi

if [ "$CONFIG_FOUND" = false ]; then
  echo "No MCP client config found."
  echo ""
fi

echo "Add the Floo server to your MCP client config:"
echo ""
echo '  {'
echo '    "mcpServers": {'
echo '      "floo": {'
echo '        "url": "https://api.getfloo.com/mcp",'
echo '        "headers": {'
echo '          "Authorization": "Bearer ${FLOO_KEY}"'
echo '        }'
echo '      }'
echo '    }'
echo '  }'
echo ""
echo "Next steps:"
echo "  1. Set FLOO_KEY (or sign in with OAuth in your MCP client)"
echo "  2. Add the floo server above to your MCP client config"
echo "  3. Add a Floo Integration section to any agent prompt"
echo "     (see integrations/floo/README.md for the pattern)"
