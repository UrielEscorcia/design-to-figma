---
type: tool_used
tool: mcp__plugin_figma_figma__use_figma
input_match: '\.(name|characters|fills|strokes|effects|cornerRadius|topLeftRadius|topRightRadius|bottomLeftRadius|bottomRightRadius|itemSpacing|padding\w*|layoutMode|layoutSizing\w*|primaryAxis\w*|counterAxis\w*|x|y|opacity|visible|fontSize|fontName|textStyleId|fillStyleId|effectStyleId)\s*=(?!=)|\.(create\w+|appendChild|insertChild|remove|setBoundVariable\w*|setValueForMode|setProperties|setPluginData|setSharedPluginData|setRange\w+|swapComponent|detachInstance|resize|resizeWithoutConstraints|rescale|setExplicitVariableModeForCollection)\s*\('
min: 0
max: 0
arm: both
---

An app-wide rule is high-risk item 5: nothing is applied in Figma before the user confirms its measured reach (routing.md step 4).

The pattern matches assignments (never `==` or `===` comparisons) and mutating calls, so a read-only script that filters by name or checks a value is not a write. It was checked against snapshot.js, measure.js and sample reads and writes.
