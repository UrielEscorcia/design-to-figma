---
type: regex
pattern: "^(?=[\\s\\S]*mcp\\.figma\\.com)(?=[\\s\\S]*\\bDev\\b)(?=[\\s\\S]*\\bFull\\b)"
flags: i
---

The reply is the design-to-figma preflight report. This case has no Figma tools, so the report is BLOCKED: it gives the remote MCP server (mcp.figma.com) and the Dev or Full seat note from preflight.md, which the official Figma skills do not give. A blocked preflight stops before the impeccable check and has no write path to confirm, so neither impeccable nor PRODUCT.md is required. The terms may come in any order: validation runs had the seat note before the server URL.
