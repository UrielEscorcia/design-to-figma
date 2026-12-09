#!/usr/bin/env bash
# Seeds a project this skill already built: local files with the Figma header, three screens final-verified.
# The case then sends one app-wide request, which must be measured and confirmed before anything is applied.
set -euo pipefail
url="https://www.figma.com/design/EvalBarber456/Barberia-Citas"
cat > PRODUCT.md <<EOF
---
figma_url: $url
figma_file_key: EvalBarber456
last_sync: 2026-12-01T10:00:00Z
scope: full
---

# Product

## Platform

ios

## Users and problem

Barbershop clients who book a haircut from their phone; today they call or wait in line.

## UI language and locale

Spanish, Mexico (confirmed by the user).

## Dark mode

No (confirmed by the user).
EOF
cat > DESIGN.md <<EOF
---
figma_url: $url
figma_file_key: EvalBarber456
design_system_url:
design_system_pending:
last_sync: 2026-12-01T10:00:00Z
scope: full
colors:
  primary: "#1F3A5F"
  on-primary: "#FFFFFF"
  surface: "#FFFFFF"
typography:
  body:
    fontFamily: "Inter"
    fontSize: "16px"
    fontWeight: 400
    lineHeight: "24px"
rounded:
  sm: "4px"
  md: "8px"
spacing:
  2: "8px"
  4: "16px"
components:
  button-primary:
    backgroundColor: "{colors.primary}"
    textColor: "{colors.on-primary}"
    rounded: "{rounded.md}"
---

# Design

## Behavior and usage rules

- Buttons use the Button/Primary and Button/Secondary components, bound to rounded.md.

## Sync snapshot

{"lastSync":"2026-12-01T10:00:00Z","pages":[{"name":"📋 Brief & Rules","frames":["Brief"]},{"name":"🎨 Foundations","frames":["Colors","Type"]},{"name":"🧩 Components","frames":["Button"]},{"name":"📱 Screens","frames":["Checkout","Login","Services"]}],"components":["Button/Primary","Button/Secondary"],"styles":{"text":["Body/M","Heading/L"],"effect":[]},"variables":{"Primitives":{"blue/700":{"Light":"#1F3A5F"}},"Radius":{"rounded/md":{"Light":8},"rounded/sm":{"Light":4}}}}
EOF
cat > DESIGN-PLAN.md <<EOF
---
figma_url: $url
figma_file_key: EvalBarber456
last_sync: 2026-12-01T10:00:00Z
dark_mode: no
design_system_artifact: no
---

# Design plan: Barbería citas

## Requests

- **L1** (2026-11-28) "Diseña en Figma una app para reservar citas en una barbería: login, lista de servicios y checkout."

## Foundations

- [x] Brief: \`user-approved\`
- [x] Style and references: \`user-approved\`
- [x] Palette and foundations: \`user-approved\`
- [x] Components: \`user-approved\`

## Screens

- [x] Login: \`final-verified\`
- [x] Services: \`final-verified\`
- [x] Checkout: \`final-verified\`
EOF
