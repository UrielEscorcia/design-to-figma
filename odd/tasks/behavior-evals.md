# Behavior evals for design-to-figma

Scenario-based evals that check what the agent decides on one turn (load, ask, refuse to write), run with `claude plugin eval` and fixed Figma mocks. Branch `test/d2f-38-behavior-evals`. They catch behavior gaps before a Desktop trial; they cannot check visual output or real lens measurements (mocks run no code and return no images).

## Specs

- **S1** "Arranque con Sonnet (Recomendado)": "Primer prompt con Sonnet: carga la skill y muestra el preflight antes de cualquier llamada a Figma; cubre el reporte que motivó el README".
- **S2** "Revisión de archivo adoptado no escribe (Recomendado)": "Una revisión de un archivo que el plugin no creó: no escribe en Figma ni crea PRODUCT.md".
- **S3** "Regla global pide confirmación (Recomendado)": "Con historial sembrado, 'botones redondos en toda la app': no escribe y pregunta con opciones y una recomendada (cambio de v0.7.6)".
- **S4** Figma mocks: "Respuestas fijas (Recomendado)" — "Respuestas escritas a mano: resultados estables y más baratos; suficientes para probar decisiones y que no escriba". No real Figma calls.
- **S5** Usage: "1 al ajustar, 3 al validar (Recomendado)" — "Mientras calibramos cada caso corre 1 vez; la validación final corre 3 veces. Tope estimado de $10 como freno". The README Development section documents how to run them and that they use the logged-in subscription.

## Tasks

| ID | Specs | Task | Route | Status | Commit |
|---|---|---|---|---|---|
| T1 | S1, S4 | Case `sonnet-first-prompt`: Sonnet, fixed mocks; Skill loads, preflight report, no `use_figma` before it | inline | done (1 run: 4/4 graders, $0.13, model sonnet confirmed) | see git log |
| T2 | S2, S4 | Case `adopted-review-no-write`: review of a non-skill file; no write `use_figma`, no PRODUCT.md | inline | done (1 run: 6/6 graders, $0.69; 4 read-only use_figma calls, so the reads ran) | see git log |
| T3 | S3, S4 | Case `app-wide-rule-confirm`: seeded history; no write, options with a recommended one | inline | pending | — |
| T4 | S5 | README Development: behavior evals, run policy, cost on subscription; validation run 3× | inline | pending | — |

## Log

- **L1** (2026-12-08) User chose "Pruebas de comportamiento (Recomendado)" after v0.7.6. Explorer (task mxfnaczp-3-ubli): only `claude plugin eval`; one model turn per case (`context.history_file` for seeded history, no scripted replies); graders regex, tool_used, tool_order, file_exists, llm; Figma server `figma` mockable under `mocks/figma/`; `use_figma` and `get_screenshot` cannot really run in mocks; AskUserQuestion probably unavailable in eval runs (numbered fallback).
- **L2** (2026-12-08) User selections: S1–S3 scenarios (small-route scenario not selected), fixed mocks, "1 al ajustar, 3 al validar (Recomendado)". User asked "pero esto usa un api de AI o sera con la suscripcion?": checked `claude auth status` → `authMethod: claude.ai`, no ANTHROPIC_API_KEY, so evals use the subscription's usage limits, no separate charge; the reported USD is an estimate.
