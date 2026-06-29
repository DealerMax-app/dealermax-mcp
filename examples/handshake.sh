#!/usr/bin/env bash
# Minimal raw JSON-RPC handshake against the DealerMAX MCP server.
# No API key required. Requires curl (and jq for pretty output, optional).
set -euo pipefail
URL="https://mcp.dealermax.app/mcp"
ACCEPT="Accept: application/json, text/event-stream"

echo "# initialize"
curl -s -X POST "$URL" -H "Content-Type: application/json" -H "$ACCEPT" \
  -d '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2025-06-18","capabilities":{},"clientInfo":{"name":"example","version":"1.0"}}}' \
  | sed 's/^data: //' | { jq . 2>/dev/null || cat; }

echo "# tools/list"
curl -s -X POST "$URL" -H "Content-Type: application/json" -H "$ACCEPT" \
  -d '{"jsonrpc":"2.0","id":2,"method":"tools/list","params":{}}' \
  | sed 's/^data: //' | { jq '.result.tools[].name' 2>/dev/null || cat; }
