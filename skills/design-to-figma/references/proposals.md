# Proposals

Before building in Figma, show two or three distinct directions inside the confirmed style and palette ([style-discovery.md](style-discovery.md)) so the user can compare, pick one, or ask for more. The proposal is only a base. Only the chosen direction is built in Figma, and from then on Figma is the source of truth.

## What a direction is

Gate: do not generate directions until the user has confirmed the palette as a swatch artifact ([style-discovery.md](style-discovery.md), section 5), or the palette was provided by the user and recorded (section 0) and its pairs that failed AA were resolved with the user. All directions share the confirmed palette. A direction differs from the others in structure and character (layout, hierarchy, density, type pairing, imagery), never in palette; with a look provided by the user, only in structure, hierarchy and density (Provided look, below). Without a provided look, a direction may change how much accent is used, not the palette itself. All directions use the confirmed style and its traits, real content in the product's UI locale from the brief, and no skeuomorphism or literal metaphors. Name each direction in two or three words and describe it in one line.

When impeccable is present, its direction step supplies the candidates (with the style passed as in [quality-bar.md](quality-bar.md)); otherwise derive them yourself.

## Provided look

When the user provided the look (a UI reference image, screenshots or an existing design: section 0 of [style-discovery.md](style-discovery.md)), every direction stays inside it. Directions vary only structure, hierarchy and density: layout, navigation placement, what leads the screen, how much is shown at once. They keep the reference's radius, elevation (shadows or borders), color use (which roles carry color, accents, gradients), type (families, scale, weights) and imagery. A density variant the brief asks for (for example a compact mode for accountants) may tighten spacing and type size, but it keeps the same radius, elevation and color use. Name in each direction's line what it keeps from the reference. Explore another look only when the user asks for it.

## Where to show them

Never target claude.ai/design projects and never call the `DesignSync` tool. Claude Design now lives in Claude as artifacts.

| Surface | How |
|---|---|
| Claude Code | Artifact tool with `action: "quickstart"` and `intent: "design"`. The result lists the Design type available to the account. Never hardcode a type URL; it is account-scoped. Publish with that `type_url`, a title (for example `<Product> — <Scope> directions`) and `auto_open: "after_first_write"`, then follow the type's own instructions: artboards on a canvas, one artboard per direction. Artifacts are private by default. |
| Claude Desktop chat or Cowork | The chat's Design output (Output → Design), or the Artifacts Design template. One artboard or section per direction. |
| No design surface | Build quick direction frames on a `🧪 Explorations` page in Figma, one frame per direction at low fidelity. Delete the page after the choice, and say so in the report. |

## Use the project's design system

When the project has a Design System artifact (`design_system_url` in `DESIGN.md`, see [design-system-artifact.md](design-system-artifact.md)), do not set `design_systems: false` on the quickstart call, and choose that design system, so new proposals use the real tokens. Without one, call quickstart as usual.

## After they are shown

1. Ask which direction to build, or whether to adjust or generate more. Wait for the answer.
2. If the user rejects the palette after seeing the directions, return to the palette gate, confirm a new palette, then regenerate. If the user asks for other changes or more options, regenerate within the same style and show them again. At most two extra rounds in total, palette resets included, then ask the user to pick.
3. Record the chosen direction (name, one-line rationale) in `DESIGN.md` Overview and, in project mode, in the Brief page.
   - Persist the direction comps: a session scratchpad is temporary and a resume must not depend on it. With a writable project folder, copy the comp source files into `directions/` at the folder root. With no writable folder, deliver the comp source files as downloads together with the other files, and tell the user to keep them with the project. In every case, record the folder (or "delivered as downloads") and the artifact URL in `DESIGN-PLAN.md` (`Chosen direction`). On resume, build the remaining screens from there; when the comps were downloads, ask the user to attach them, and fall back to the artifact URL.
4. Run impeccable `critique` (or the built-in checklist) on the chosen direction before the Figma build ([quality-bar.md](quality-bar.md)).
