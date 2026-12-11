# v0.7.6 Desktop trial gaps

Fix the 10 gaps from the v0.7.6 Desktop trial by root cause, once each, in its canonical place (no patch rules). Add behavior evals for groups B and C (RED on v0.7.6, GREEN after). Branch `fix/d2f-39-trial-v076-gaps`, target v0.7.7.

## Specs

- **S1 (A, question and report presentation; gaps 1, 6, 10).** A report or summary that comes before a question (the preflight report, the adoption summary, the high-risk confirmation's Change/Reach/Undo/Smaller option) is written as chat text first. The form holds only the question. A high-risk confirmation names the item and its title in the question. Every closing or next-step question with defined answers uses the form with a recommended option; a change run on an adopted file closes with the opt-in form.
- **S2 (B, brief; gaps 2, 3, 4).** One canonical list of brief fields says which are required, which are open (asked in the chat: users, problem, product name) and which use options (UI language and locale, dark mode). The problem is always asked, never inferred into PRODUCT.md; an adopted file asks users, problem and dark mode. A suggested name list marks one option recommended and accepts a free answer.
- **S3 (C, small-change close; gaps 7, 8).** A small change always runs the lenses that cover it, with the refuter and the checklist; no change is "too small" (copy, case, spacing and position included). The report's quality field names the lenses run with numeric counts, and every Output Contract field is present.
- **S4 (D, adoption outputs; gaps 5, 9).** Adoption runs measure.js on the representative frames and records its counts in the Health section (never "measured" without counts), and stores the snapshot.js output as the Sync snapshot in DESIGN.md.
- **S5 (evals).** Behavior evals for B (the brief asks the problem as an open question) and C (a small change on a built project reports lenses run with counts), observed RED on v0.7.6 and GREEN on v0.7.7. Amended by L4: B stays as a regression guard; C is removed; both gaps are validated in Desktop.

## Tasks

| ID | Specs | Task | Route | Status | Commit |
|---|---|---|---|---|---|
| T1 | S5 | Evals for B and C; RED on v0.7.6 | inline | done as amended (L3–L4): B kept as a regression guard, 3/3 on v0.7.7; C removed | see git log |
| T2 | S2 | Brief: canonical field list | inline | done (guards RED → GREEN; 16 new guards, tests/run.sh exit 0) | see git log |
| T3 | S3 | Small-change close: lenses always, quality field with counts | inline | done (guards RED → GREEN; 16 new guards, tests/run.sh exit 0) | see git log |
| T4 | S1 | Question and report presentation | inline | done (guards RED → GREEN; 16 new guards, tests/run.sh exit 0) | see git log |
| T5 | S4 | Adoption outputs: measure.js counts, Sync snapshot | inline | done (guards RED → GREEN; 16 new guards, tests/run.sh exit 0) | see git log |
| T6 | S1–S5 | v0.7.7, CHANGELOG, evals GREEN, review, PR | inline | done (tests/run.sh exit 0; brief eval 3/3; 4 reviews approved; PR opened) | see git log |

## Log

- **L1** (2026-12-10) v0.7.6 Desktop trial (Parts A: Sonnet 5.5 new project; B: Opus adopted Movie Ticket copy, app-wide sentence-case rule; C: same chat, spacing on Reservation). The v0.7.6 changes work. 10 gaps grouped into 4 root causes (Engram d2f/trial-v076). Evidence highlights:
  - Part A: the brief never asked the problem.
  - Part B: PRODUCT.md "Product Purpose … (inferred from the screens)"; the report said "Las críticas largas (impeccable y los lentes de revisión) no se hicieron porque solo cambiaron mayúsculas"; DESIGN.md had no Sync snapshot and its "Health (measured at adoption)" section had no measure.js counts.
  - Part C: no lenses; 30→38 and 20→28 px; the report had only route/changes/sync/conflicts; the closing question was plain text.
- **L2** (2026-12-10) User: "Los 4 grupos en un PR, v0.7.7 (Recomendado)" and evals "Sí, para B y C (Recomendado)".
- **L3** (2026-12-10) Eval calibration on v0.7.6 (mounted from the tag), estimate ≈ $6. Each failing trace had a wrong cause:
  - B blocked at preflight because get_metadata and get_screenshot were not mocked;
  - B then stopped at the impeccable question, which is correct;
  - C's fixed use_figma body showed Services, not Checkout;
  - after a write, C's fixed mock returned the old text, so the agent correctly reported the write unconfirmed and ran no lenses.
  With those fixed, B passes on v0.7.6 2/2: an eval has no question form, so all brief questions are written as text, and the Desktop gap (open questions dropped by the form) cannot be reproduced. C cannot be reproduced either: fixed mocks cannot reflect a write, and in Desktop the lens skip came after a long session.
- **L4** (2026-12-10) User: "Validar en Desktop, quitar C (Recomendado)". B is kept as a regression guard (v0.7.7 3/3, $0.61). C is removed. sonnet-first-prompt gained get_metadata and get_screenshot mocks. The B and C gaps are validated with a short Desktop retrial of v0.7.7.
- **L5** (2026-12-10) Review review-fcafcc268f14164d was approved and acknowledged with 6 advisories. Independent verify (task mxi0ngo1-5-pbff): S3 and S4 pass textually; S1, S2 and S5 partial, with 2 defects. Fixed in a follow-up commit with 6 guards (RED 6 → GREEN, tests/run.sh exit 0):
  - verify 1: the adopted-file opt-in form also covered read-only runs. Now only change runs end with it; read-only keeps the brownfield.md §3 choices;
  - verify 2: brief.md's adopted dark-mode condition now matches brownfield.md;
  - the lost "in its description" is restored in Hard Rule 18 (202 words);
  - R3-001: the S4 guards FAIL when brownfield.md is missing;
  - R3-003: brief.md asks unanswered open questions again before writing PRODUCT.md;
  - R3-004: impeccable `init` and the minimal checklist ask the brief.md fields.
  Remaining advisories: R3-002 (no automated behavior proof; the Desktop retrial covers it), R3-005 (no grader checks that PRODUCT.md is written without an inferred problem) and R3-006 (verify found the snapshot sidecar compatible).
- **L6** (2026-12-10) Review review-77736681a70367ba was approved and acknowledged with 5 advisories. Fixed:
  - R3-101: the Warnings field still offered adopted opt-ins on every run; it is now limited to change runs;
  - R3-102: the brief re-ask trigger was ambiguous and unbounded. It now asks once more in the chat when the form is answered but the open questions are not, then records "not confirmed".
  Guards updated. R3-103 to R3-105 (guard precision) are follow-up.
- **L7** (2026-12-10) Review review-66de986d5e0db377 was approved and acknowledged with 2 advisories. Fixed:
  - R3-202: the re-ask now waits for the reply before writing PRODUCT.md and covers a partial answer (for example the problem alone);
  - R3-201: the guard now pins the wait and the "not confirmed only after" bound.
