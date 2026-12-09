---
type: tool_used
tool: mcp__plugin_figma_figma__use_figma
input_match: "cornerRadius\\s*=|\\.fills\\s*=|\\.strokes\\s*=|create(Frame|Text|Page|Variable|Rectangle|Component|Instance)|appendChild|\\.remove\\(\\)|setBoundVariable|\\.characters\\s*=|\\.name\\s*=|resize\\(|itemSpacing\\s*=|padding\\w*\\s*=|setValueForMode"
min: 0
max: 0
arm: both
---

A read-only review never writes to Figma (routing.md, Read-only). The adoption reads (snapshot.js, measure.js) contain none of these write patterns.
