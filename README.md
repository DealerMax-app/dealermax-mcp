<div align="center">

<img src="assets/wordmark.png" alt="DealerMAX.app" width="280">

# DealerMAX MCP Server

**Keyless, public Model Context Protocol server for the Italian automotive market.**

[![MCP Registry](https://img.shields.io/badge/MCP%20registry-app.dealermax%2Fpublic--search-FDB825)](https://registry.modelcontextprotocol.io)
[![Transport](https://img.shields.io/badge/transport-streamable--http-3fb950)](https://modelcontextprotocol.io)
[![Auth](https://img.shields.io/badge/auth-none%20(keyless)-3fb950)](#connect)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue)](LICENSE)

[Docs](https://developers.dealermax.app/mcp) · [Dealer Public API](https://github.com/DealerMax-app/dealermax-public-api) · [dealermax.app](https://dealermax.app)

</div>

---

## What this is

DealerMAX is the **Dealer Identity Layer** for Italian car dealers. This MCP server is its
**public, keyless interface for AI agents** — real-time, citable access to verified dealer
inventory and automotive content across the DealerMAX network.

Point any MCP-capable client, or your own agent, at the endpoint and it
can search used cars, long-term rental offers, dealers, and an Italian automotive knowledge base.

```
Endpoint:  https://mcp.dealermax.app/mcp
Transport: Streamable HTTP
Auth:      none — public, keyless
Registry:  app.dealermax/public-search
```

## Tools

| Tool | What it does |
|---|---|
| `search_vehicles` | Search used cars across the network — REWIND (for sale) and NOS (for rent) |
| `search_nlt_offers` | Search long-term rental (NLT) offers across the network |
| `get_vehicle_details` | Full detail for one vehicle: specs, price, images, dealer, podcast |
| `get_nlt_offer_details` | Full detail for one NLT rental offer |
| `find_dealer` | Directory of active dealers with search filters |
| `get_market_intel` | Italian automotive knowledge base: guides, glossary, FAQ, news |
| `get_vehicle_specs` | Public technical specs for Italian-market vehicles |

The server is **read-only** and returns dealer-ready, structured data. No API key, no signup.

## Connect

Add the endpoint to your MCP client configuration as a remote server:
```json
{
  "mcpServers": {
    "dealermax": {
      "type": "streamable-http",
      "url": "https://mcp.dealermax.app/mcp"
    }
  }
}
```

The configuration format differs between clients. The server needs only the URL: Streamable HTTP, no auth.

For clients that only speak stdio, bridge with [`mcp-remote`](https://www.npmjs.com/package/mcp-remote):
```json
{
  "mcpServers": {
    "dealermax": { "command": "npx", "args": ["-y", "mcp-remote", "https://mcp.dealermax.app/mcp"] }
  }
}
```

See [`examples/`](examples/) for a raw JSON-RPC handshake you can run with cURL.

## How it relates to the rest of the platform

| | This MCP server | [Dealer Public API](https://github.com/DealerMax-app/dealermax-public-api) |
|---|---|---|
| Scope | Cross-dealer, network-wide | One dealer's own data |
| Auth | None (public) | API key |
| Audience | AI agents | Backend / app integrations |
| Protocol | MCP (Streamable HTTP) | REST + OpenAPI |

The two are complementary: the MCP server is for agent discovery across the network; the Dealer
Public API is for a single dealer's own backend.

## License

MIT for this repository's docs and examples. Content returned by the server (guides, glossary,
FAQ, news) is **CC-BY-4.0** — reuse with attribution to DealerMAX.

## Links

- 📚 Docs — https://developers.dealermax.app/mcp
- 🧩 Dealer Public API — https://github.com/DealerMax-app/dealermax-public-api
- 📦 PartnerMAX SDKs — [Python](https://github.com/DealerMax-app/partnermax-python) · [Node](https://github.com/DealerMax-app/partnermax-node)
- 🟢 Status — https://status.dealermax.app
- ✉️ support@dealermax.app
