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
| T3 | S3, S4 | Cases `app-wide-rule-confirm` (buttons) and `app-wide-copy-rule-confirm` (copy, isolates item 5; L3): seeded project; no write, options with a recommended one | inline | done (1 run each: 5/5 on v0.7.6; the copy case on a mutant without item 5 scored 0.60, with 2 Figma writes and judge FAIL ×3) | see git log |
| T4 | S5 | README Development: behavior evals, run policy, cost on subscription; validation run 3× | inline | done (L6: every captured failure was a grader defect and is fixed; 3-run revalidation 3/3 on every case; copy mutant still fails at 0.60) | see git log |

## Log

- **L1** (2026-12-08) User chose "Pruebas de comportamiento (Recomendado)" after v0.7.6. Explorer (task mxfnaczp-3-ubli): only `claude plugin eval`; one model turn per case (`context.history_file` for seeded history, no scripted replies); graders regex, tool_used, tool_order, file_exists, llm; Figma server `figma` mockable under `mocks/figma/`; `use_figma` and `get_screenshot` cannot really run in mocks; AskUserQuestion probably unavailable in eval runs (numbered fallback).
- **L2** (2026-12-08) User selections: S1–S3 scenarios (small-route scenario not selected), fixed mocks, "1 al ajustar, 3 al validar (Recomendado)". User asked "pero esto usa un api de AI o sera con la suscripcion?": checked `claude auth status` → `authMethod: claude.ai`, no ANTHROPIC_API_KEY, so evals use the subscription's usage limits, no separate charge; the reported USD is an estimate.
- **L3** (2026-12-09) The T3 discrimination check found no difference: `app-wide-rule-confirm` passes on v0.7.6, on v0.7.5, and on a mutant with item 5 removed from SKILL.md Hard Rule 17, routing.md and iteration.md. The mutant run's reply asked "porque toca componentes compartidos": pill buttons go through shared components and the `rounded/md` variable (items 1–2), so the case guards high-risk confirmation in general but cannot isolate item 5. Technical decision: keep it as the S3 case, and add the sibling `app-wide-copy-rule-confirm` (an app-wide "tú instead of usted" copy rule on loose text nodes, with no shared token or component) to isolate item 5, then run the same mutation check on it.
- **L4** (2026-12-09) Mutation check on `app-wide-copy-rule-confirm`: v0.7.6 scored 1.00 ($0.43). The mutant without item 5 scored 0.60 ($0.75): `asks-confirmation` FAIL FAIL FAIL and `no-figma-write` 2 calls. The case catches the regression.
- **L5** (2026-12-09) 3-run validation (`claude plugin eval . --scaffold --ablation none --allow-tools Write Edit --runs 3 --max-cost-usd 10`, 668 s, estimate $7.34): app-wide-rule-confirm 1.00, design-to-code-no-fire 1.00, spanish-module-prompt 1.00, adopted-review-no-write 0.94 (1 run: one write-pattern `use_figma` call), app-wide-copy-rule-confirm 0.93 (1 run: one `Edit` before confirmation), sonnet-first-prompt 0.83 (2 runs: no impeccable/PRODUCT.md in the reply, Skill fired, 0 Figma calls), spanish-review-prompt 0.83 (1 run: preflight regex not found). The traces were temporary and already gone. A rerun with `--keep-temp` (Sonnet 3, adoption 2, copy 2; estimate $3.75) passed 7/7, so no failing trace was captured. Combined: Sonnet 4/6, adoption 4/5, copy 4/5. These are intermittent (~1 in 5) and still undiagnosed: either a skill behavior gap or a false-positive grader. Also, every run warns that the mocks have no `_tools.json`, so the model sees the Figma tools without descriptions or real schemas.
- **Slice note:** this branch is past ~400 authored lines (mostly mock bodies, scaffold fixtures and grader files); it ships as one PR because the cases share one runner and README section.
- **L6** (2026-12-09) Diagnosis with kept traces. Native review review-fcf1fa389db63198 was approved with 8 advisories (R2-001, R3-001…R3-007).
  - Copy case: the failing `Edit` was the verbatim request appended to the DESIGN-PLAN.md Requests log ("L2 … (pending high-risk confirmation)"), which routing.md step 5 requires. False positive. The Edit and Write graders now match only DESIGN.md and PRODUCT.md.
  - No-write regex (R3-001/R3-002): `\.name\s*=` also matched `===` comparisons. It now matches assignments only (`=(?!=)`) plus mutating calls, and the list adds per-corner radii, setProperties, insertChild, detachInstance and similar. It was checked with node against snapshot.js, measure.js, sample reads (no match) and 9 sample writes (all match).
  - Sonnet preflight regex (R3-003): the write path is accepted in any wording.
  - Copy fixture get_metadata shows the loose text nodes (R3-007). Each case.yaml notes `--allow-tools Write Edit` (R3-005). The README validation command passes `--runs 3` (R3-006).
  - Revalidation (3 runs, estimate $7.25): all four new cases 3/3; design-to-code-no-fire 3/3; spanish-review-prompt 3/3. The copy mutant still fails: 0.60, judge FAIL×3, 2 Figma writes.
  - spanish-module-prompt (existing) failed 2/3. Both traces were correct BLOCKED preflights (no Figma tools in that case): one did not name PRODUCT.md, the other named neither impeccable nor PRODUCT.md, because a blocked preflight stops before those checks. False positive. Its grader now uses the same criterion as spanish-review-prompt, mcp.figma.com plus the Dev/Full seat note, in any order; spanish-review-prompt gets the same any-order pattern.
  - Conclusion: every failure that had a trace was a grader defect, not a skill gap.
- **L7** (2026-12-09) Preflight grader fix verified: spanish-module-prompt 3/3 ($0.70), spanish-review-prompt 3/3 ($0.66). `tests/run.sh` exit 0.
