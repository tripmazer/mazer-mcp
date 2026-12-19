#!/usr/bin/env bash
# Lists the Mazer MCP server's tools over plain HTTP.
# Get a free test key (tm_test_…) at https://tripmazer.com/developers/console/keys
set -euo pipefail
: "${TRIPMAZER_KEY:?Set TRIPMAZER_KEY to a Mazer API key}"

curl -sS https://mcp.tripmazer.com/mcp \
  -H "Authorization: Bearer ${TRIPMAZER_KEY}" \
  -H "Content-Type: application/json" \
  -H "Accept: application/json, text/event-stream" \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/list"}'
echo
