# Consolidate skill rules and close review advisories

Consolidate the design-to-figma skill after the v0.7.1–v0.7.5 trial patches: one home per rule, no contradictions, generalized patch rules, stale text fixed. Behavior stays the same except where the user resolves a contradiction. Branch `refactor/d2f-36-consolidate-rules`, target v0.7.6.

## Specs

- **S1** Contradictions resolved (audit §2): read-only runs are excluded from automatic Figma → local sync; the Risk line uses one format, `Risk: item N (<title>: reason)`, everywhere; route labels come from one list in routing.md; "one form per gate" and Hard Rule 18 "one form per step" become one rule; recording an adoption from a read-only run has a defined route; adoption brief questions are stated once; re-verify lens selection uses the critique-lenses.md wording; accents follow the provided look (T6, "si le pasamos una referencia UI que no se salga de esa referencia"); the dark-mode checklist covers Light+Dark up front. Items that need a user decision (app-wide rules, small-route checks, adoption brief, DesignSync date) follow the Log answer.
- **S2** Duplicates (audit §1) live in one home; other places link to it instead of restating it.
- **S3** Patch-style clusters (audit §3) become one general principle each: one-change values stay local, provenance tags, Hard Rule 18 shortened with the step order moved to routing.md/brownfield.md, lens selection by measured property, the Risk-line example, opt-ins stated once.
- **S4** Stale or garbled text fixed (audit §4): critique-lenses.md:20, style-discovery.md:65 "step 3", the leftover manual enumeration wording in sync-rules.md and SKILL.md, the file-wide `hr18` guard at run.sh:482, S18 order in design-harness.md.
- **S5** Every recorded review advisory has a final status in design-harness.md; tests/run.sh guards pin the new wording; `tests/run.sh` and `validate-skill.sh` pass; version 0.7.6 with a CHANGELOG entry.

## Tasks

| ID | Specs | Task | Route | Status | Commit |
|---|---|---|---|---|---|
| T1 | S1 | Resolve the contradictions (after the user's decisions) with guards RED → GREEN | inline | done (guards RED 15 → GREEN; only the version guard fails until T3) | this commit |
| T2 | S2, S3 | Single homes for duplicates and general principles for patch clusters; guards updated | inline | done (guards RED 10 → GREEN; Hard Rule 18 257 → 204 words; scope narrowed in L4) | this commit |
| T3 | S4, S5 | Stale text, guard scope, advisory statuses, v0.7.6 + CHANGELOG | inline | done (guards RED 5 → GREEN; tests/run.sh exit 0) | this commit |

## Log

- **L1** (2026-12-08) User: "hola, puedes ver en que nos quedmaos y que pendientes tenemos a mejorar y asi decidir lo que falta por hacer, igual y antes de seguir con algo mas revisamos que podemos implementar pare mejorar todo". Chose "Consolidar reglas + limpiar avisos (Recomendado)".
- **L2** (2026-12-08) Audit by gentle-ai-explore (task mxf5r4hw-1-pxry): 14 duplicate clusters, 10 contradictions, 7 patch clusters, stale DesignSync date (2026-12-14), estimated saving 45–65 lines (~2k tokens). Advisories R3-001…R3-005 and R2-read-only-adoption already fixed; S22/S23 deferred advisories never listed with IDs.
- **L3** (2026-12-08) User decisions for S1: app-wide rules — "Confirmar antes de aplicar (Recomendado)"; small-route checks — "Lentes proporcionales + checklist (Recomendado)"; adoption brief — "Usuarios, problema, modo oscuro (Recomendado)" (language and locale inferred from the copy, marked observed); DesignSync — "Quitar la fecha, dejar la prohibición (Recomendado)".
- **L4** (2026-12-08) Scope decision for T2 (technical): the point-of-use restatements that guards pin (one-change values in brownfield.md and critique-lenses.md, opt-ins in brownfield.md §3–§5, provenance, the tappable-resize sentence) stay where they are. The design-harness history shows that a rule kept in only one file gets skipped (T9 root cause: "the no-new-feature rule lived only in screen-loop.md"), so short reminders at the point of use are kept on purpose. Consolidated: the File name and collection-mode details now point to their homes, claude.ai/design points to Hard Rule 6, and Hard Rule 18 is shorter.
- **L5** (2026-12-08) Native review review-1d5048cc626d207d approved and acknowledged (lenses readability and reliability), with 4 non-blocking advisories: R3-001 two new Hard Rule 18 guards were file-wide; R3-002 nothing pinned that snapshot.js returns effect styles and per-mode values; R3-003 the accent guard was satisfied by the phrase anywhere in the file; R3-004 the date guard matched loose literals. Independent verify (task mxf6i39n-2-j74z): S2, S3, S5 pass; S1 and S4 partial with two defects: (1) snapshot.js returns no page IDs, but sync-rules.md step 2 and SKILL.md still need `get_metadata(nodeId=<pageId>)`; (2) the adoption brief questions were listed twice in brownfield.md. All six were fixed in a follow-up commit, guards RED 3 → GREEN, tests/run.sh exit 0.
