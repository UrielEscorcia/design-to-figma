# Feature: design harness for design-to-figma

- **Engram mirror:** `odd/design-harness/tasks`
- **Branch:** `feat/d2f-17-harness-base` (from `main` at `186500b`)
- **Goal:** make design-to-figma for designers what gentle-ai is for developers, keeping the current flow intact. Define the base before the idea list.

## Specs

- **S1** Add the harness without losing the current flow: "implementar harness en este plugin pero sin perder lo que ya tenemos y lo que hacemos bien". The Hard Rules, gate sequence, screen loop, quality gate, sync rules, Design System artifact and `DESIGN-PLAN.md` stay as they are for large work.
- **S2** Out of scope: "quitar lo de Judgment Day de diseño y los tests ya que no tenemos test en diseño". `tests/run.sh` keeps checking the plugin's own structure.
- **S3** Authorize: a read-only request (review, compare, explain) writes nothing to Figma or to the local files.
- **S4** Size: a small change (a clear tweak to something that already exists, with no new product or style decision and no high-risk item) runs inline through `iteration.md` and skips the brief, style, palette, proposal and file gates. A large change (a new project or a new screen) follows the current flow unchanged.
- **S5** Design high-risk items: shared tokens or variables, components used by several screens, deleting frames, and brand foundations.
- **S6** High-risk changes ask for confirmation. User's words: "un cambio de riesgo que pida confirmacion para validar lo que puede pasar". Before applying, show the measured reach, whether the change can be undone and a smaller alternative; apply nothing without a yes.
- **S7** Verbatim requests: the user's original request is stored verbatim in `DESIGN-PLAN.md` and passed to builders by reference, never paraphrased.
- **S8** The final report states the route taken and a risk line.
- **S9** The skill loads for real prompts like L4: "tratemos que se cargue el plugin con este tipo de prompts". In the L4 trial, the agent "no detecto que debia usar el plugin y se fu directo a usar solo figma".
- **S10** User-provided decisions: "ahi si ya le pasamos la typo y los colores deberia de tomarlos y seguir con lo que falte, ya no repetir esos pasos, pero si seria bueno que tome referencias para saber como se debe contruir el producto con referencias reales".
- **S11** A provided UI reference bounds the directions: "si ajustemos eso, si le pasamos una referencia UI que no se salga de esa referencia".
- **S12** Every screen in Screens, system test screens included, runs the full loop before approval, and no backup files are left in the user's folder (Desktop trial: Inicio was offered for approval without the review fields, and a DESIGN.md.bak was left behind). L7 "hazlo".
- **S13** Questions with defined options use the surface's question form: "podemos hacer que las preguntas las haga a travez del form que luego manda con opciones? forzar eso cada vez que pregunte algo definido?".
- **S14** Critique fixes never add product features without the user's yes. In the point 2 trial, the direction critique said "Questions skipped: las correcciones se aplican directo en la construcción en Figma" and included new actions ("Corregir" inline, a "¿Qué es esto?" help pattern, "Registrar pago" on the mobile card). L9 "hazlo ahora y asi probamos el punto 3 con todo esto".
- **S15** Point 3 trial findings. L10: "listo ya cancele podemos generar el pr 24, con esto cerramos la ronda y reviso los prs".
  1. Every report carries the full Output Contract, with Route and risk and Pending conflicts.
  2. App-wide rules go to DESIGN.md and the Brief page without asking.
  3. No visual workarounds to fake component states.
  4. Every form marks a recommended option, high-risk decisions included.
  5. Questions that depend on another answer come in a later turn.
- **S16** Version tracking: "seria bueno manejar tags de las versiones y tambien meter los releases con un changelog de todo lo implementado y que en cada release tiene asi tenemos seguimiento de todo lo que vamos haciendo y mejorando". The user chose automatic releases through a GitHub Action.
- **S17** Critique lenses (T2), confirmed by the user ("arrancamos T2"): four lenses (hierarchy/readability, accessibility, system consistency, copy/UX) with node ID + screenshot evidence and a refuter, without replacing the current critique and gate. They run in proportion to the change ("Según lo que cambió").
- **S18** Tested measurement scripts, chosen over T3 ("Scripts de medición (Recomendado)"); the goal is to advance the work and test later, saving Figma calls. Read-only `use_figma` scripts: one call measures frames for the lenses and the refuter, and one builds the sync snapshot.
- **S19** Brownfield mode (L13): work on existing Figma files the plugin did not create. Adoption writes nothing to the file without asking: "Nada sin preguntar (Recomendado)". It reads the file with snapshot.js and measure.js, derives local PRODUCT.md/DESIGN.md, confirms the look with the user and keeps the file's own pages. Adding the Brief page or turning hardcoded values into variables is offered as an optional high-risk step.
- **S20** Review prompts load the skill (L14). In the v0.7.0 Desktop trial, "Revisa la pantalla principal de este archivo de Figma y dime qué mejorarías: <URL>" loaded only the official Figma skill. The description named "design or change" but not review.
- **S21** Read-only adoption (L15). On the first read-only request about a file the plugin did not create, the plugin reads the file and shows the adoption summary without writing anything; the adoption is recorded with the first change request. The user chose "Leer y mostrar; guardar al cambiar (Recomendado)". The report also gives the lens finding counts.
- **S22** v0.7.2 trial gaps (L16). The user chose "Huecos de la prueba (Recomendado)"; the native review advisories go in a separate PR. Step A gaps: #1 two dependent questions in one form; #2 recording the adoption was not offered; #3 tokenizing was mixed in as a normal option; #4 snapshot.js was not run unchanged; #5 a screenshot value was called measured. Step B gaps: #6 the write path and the change question were in one form; #7 inferred brief answers were written instead of asked; #8 the lenses were skipped for a position change; #9 componentizing was offered as an open question; #10 a one-change choice was written as a Don't rule; #11 the snapshot shape changed.
- **S23** v0.7.3 retrial gaps (L17). The user: "si arma el siguiente PR con esos ajustes", meaning only these four, with the advisory cleanup kept separate. #1 opt-ins (variables, components, chips to 44 px) appeared only as "Avisos", with a prose next step; a change run on an adopted file must end with one next-step question form offering them, each marked high risk. #2 the report listed lens results without numeric counts. #3 the Accessibility lens did not run although the chips narrowed from 70 to 50 px (a touch-target change). #4 PRODUCT.md recorded the palette and typography as "provided by the user (source: the existing Figma file)"; they were observed in the file.
- **S24** v0.7.4 trial gaps (L18). The user: "ya esta el merge ya puedes generar el otro pr pero saca el punto 4". Point 4 (the recommended option did not match the request) is out. #1 the System consistency lens reported 0 findings for 28, 26 and 16 px on a 10/20 scale; changed values must be compared with the scale recorded before the change, and reported even when the user chose them. #2 DESIGN.md frontmatter got one-change tokens (`date-to-time-gap: 28px`, `showtime-chip-height: 44px`); one-change values stay in prose until an opt-in. #3 the Risk line said "item 2 (touch target resize)" for an item 6 opt-in; it must name the item by its number and title exactly as listed.

## Tasks

| ID | Specs | Task | Route | Status | Commit |
|---|---|---|---|---|---|
| T1 | S1–S8 | Base: routing reference, SKILL.md wiring, plan template, report, README, guards, v0.4.0 | inline | done (tests pass; review approved and acknowledged, lineage review-38e6fe8ff763b2a1) | `5a91d75` |
| T1a | S6, S7 | Review advisories (non-blocking; only the locations were returned): R3-001 `SKILL.md:95` (step 0 Route), R3-002 `routing.md:57` (Requests log; older plans without a Requests section), R3-003 `routing.md:42` (measured high-risk wording), R3-004/R3-005 `tests/run.sh:279,283` (file-wide guards) | inline | done (inferred from the locations; see Log); review lineage review-aa3e44b1f98ebbb0 approved and acknowledged | `c745b38` |
| T4 | S9 | Skill trigger: directive description loaded before the Figma skills, plus a plugin eval with the real prompt and a should-not-fire case | inline | done (eval 2/2 cases, 3/3 runs each) | this commit |
| T5 | S10 | Take the palette, typography and look the user provided (style-discovery section 0); category references still run | inline | done (guards RED→GREEN) | this commit |
| T6 | S11 | Directions keep the provided look (radius, elevation, color use, type); only structure, hierarchy and density vary | inline | done (guards RED→GREEN) | this commit |
| T7b | S12 | Screen loop for system test screens; no backup files | inline | done (guards RED→GREEN) | this commit |
| T8 | S13 | Hard Rule 18: defined-option questions through the question form; one form per gate | inline | done (guards RED→GREEN) | this commit |
| T9 | S14 | Design fixes vs product additions in every critique; additions asked in a multi-select form | inline | done (guards RED→GREEN) | this commit |
| T10 | S15 | Output Contract always complete; app-wide rules in both places; no faked states; recommended option always; dependent questions later | inline | done (guards RED→GREEN) | this commit |
| T11 | S16 | CHANGELOG.md (0.1.0–0.4.7), scripts/release.sh + changelog-section.sh, release workflow, README section, guards; backfill of tags and releases after merge | inline | done (PR #25 merged; 15 releases v0.1.0–v0.4.7 published, v0.4.7 latest, tags verified, rerun skips) | 6a4fe70, 0896480 |
| T2 | S17 | Critique lenses with node ID + screenshot evidence and a refuter, run proportionally; v0.5.0 | inline | done (guards RED→GREEN) | this commit |
| T12 | S18 | measure.js + snapshot.js with Node tests against a fake Figma API; wired into lenses, refuter, sync, tool directory; v0.6.0 | inline | done (tests RED→GREEN, mutations caught) | this commit |
| T3 | — | Split the skill into trigger-first skills plus a registry | — | dropped (L12) | — |
| T13 | S19 | Brownfield adoption: references/brownfield.md (read-only adoption with snapshot.js + measure.js, page map, `scope: adopted`, opt-ins as high-risk item 6), wired into SKILL.md, routing, workflow-screen, figma-structure, iteration, DESIGN template, README; v0.7.0 | inline | done (guards RED 9 → GREEN) | this commit |
| T14 | S20 | Description names review; trigger eval evals/spanish-review-prompt with the trial prompt; guard; v0.7.1 | inline | done (guards RED → GREEN; trigger evals: review 3/3, module 3/3, no-fire 3/3) | 2bebeca, a9c30c5 |
| T15 | S21 | Read-only first request on an adopted file: adoption reads + summary, nothing recorded; recorded at the first change request; route label; lens counts in the Output Contract; v0.7.2 | inline | done (guards RED 4 -> GREEN) | this commit |
| T16 | S22 | Trial gaps #1–#11: HR18 step order and forms per step, read-only next-step question with record-adoption, brief before writing, opt-ins as high-risk forms, snapshot.js unchanged, estimated vs measured, lenses on position changes, no one-change rules; v0.7.3 | inline | done (guards RED 10 -> GREEN) | this commit |
| T17 | S23 | Retrial gaps #1–#4: next-step opt-in form at the end of an adopted change run, lens counts as numbers, Accessibility on tappable resizes, observed-in-file provenance; v0.7.4 | inline | done (guards RED 9 -> GREEN; 3 mutation probes caught; review review-64fbcc46bb66114c approved and acknowledged, its warnings fixed in the follow-up commit) | f3c102f, 51426a8 (PR #33 merged) |
| T18 | S24 | v0.7.4 trial gaps #1–#3: off-scale values against the pre-change scale (even when chosen), no one-change tokens in DESIGN.md, Risk item named by its listed title; v0.7.5 | inline | done (guards RED 5 -> GREEN; 3 mutation probes caught; review review-4bdee066b46664f6 approved and acknowledged, its warnings fixed in the follow-up: RED 2 -> GREEN) | 482f7d2 + follow-up |

## Log

- **L1** (2026-10-30) "aqui vamos a quitar lo de Judgment Day de diseño y los tests ya que no tenemos test en diseño, ahora la idea es implementar harness en este plugin pero sin perder lo que ya tenemos y lo que hacemos bien, se podria implementar eso? para definir bien la base antes de implementar la lista de ideas"
- **L2** (2026-10-30) "si suna bien ese plan, un cambio de riesgo que pida confirmacion para validar lo que puede pasar"
- (2026-10-30) T1 RED: 25 new guards failed before the content existed and no earlier guard failed. GREEN: `tests/run.sh` exit 0, and both `claude plugin validate --strict` runs pass. Native review used the readability and reliability lenses: approved with 5 advisories (T1a).
- (2026-10-30) L3 "si corrige las observaciones". T1a fixes, each inferred from its location:
  - R3-001: SKILL.md step 0 now has read-only requests read Figma and has the small route end with the report.
  - R3-003: an unclear high-risk item is measured before the route is chosen.
  - R3-002: small requests are logged too, and older plans get a Requests section without reconstructing earlier requests.
  - R3-004/005: the guards are scoped to their sections; mutation probes fail as expected.
- (2026-10-30) The T1a review (reliability lens) was approved. It again listed non-blocking advisories, still with locations only and no detail, at the same spots: SKILL.md:95, routing.md:42 and :57, and tests/run.sh:282-286. Since there is no detail to act on, the next step is a real Figma trial, not another blind fix.
- **L4** (2026-10-31) "ok mientras pruebo eso genera un pr nuevo encadenado para solucionar esto que ya es un caso practico y real. Se mando el siguiente prompt y se cargaron archivos de referencia, al darle enter no cargo el plugin, no detecto que debia usar el plugin y se fu directo a usar solo figma, el prompt es el siguiente: \"Vamos a crear el diseño en figma de un sistema de facturación mexicano.  Vamos a ir iterando modulo tras modulo agregando flujos y pantallas según lo requerido. La idea es que juntos vayamos construyendo la mejor experiencia UI.  Puedes ver el pdf donde se explica a grandes rasgos el producto para que tengas contexto de lo que se busca lograr, también encuentras el otro pdf en el cual nos indica la tarea o lo que tenemos que construir ahorita como primero modulo.  Previamente elegimos la paleta de colores, la tipografía; Geist y Geist Mono, y te dejo la imagen de como se visualiza la aplicación para que vayamos por ese rumbo. Cualquier duda pregúntame\" tratemos que se cargue el plugin con este tipo de prompts"
- (2026-10-31) T4 diagnosis: the official Figma skills have directive, trigger-rich descriptions. figma-generate-design fires on 'create a screen' and 'build ... in Figma', and figma-use is marked MANDATORY. Ours was passive ("Design a full project or one screen in Figma...") and never said to load before them. The chained branch is fix/d2f-18-skill-trigger, based on feat/d2f-17-harness-base.
- (2026-10-31) The user confirmed the failing run was Claude Desktop with v0.3.4 from main. Eval findings:
  1. With design-to-figma alone, the main description fires 3/3, so the bare suite cannot reproduce the failure.
  2. A case that lists `plugins:` loads only those plugins and drops the eval target. Both plugins are therefore staged in each case by `evals/setup.sh`: a snapshot of this plugin plus a copy of the official Figma plugin, gitignored. The baseline arm is off.
  3. Without attachments the model stops to ask for the files, so `--scaffold` stages two small PDFs and a reference image.

  Valid RED with the main SKILL.md: the skill fired 0/3. The model read the attachments and answered without loading any skill. GREEN with the description "MANDATORY first step ... Load BEFORE reading attachments, figma-use, figma-generate-design or any Figma tool": fired 3/3 with the design-to-figma preflight. The design-to-code control case never fired. Its LLM grader was flaky in both versions, so it became a regex not_contains check.
- **L5** (2026-11-02) "ahi si ya le pasamos la typo y los colores deberia de tomarlos y seguir con lo que falte, ya no repetir esos pasos, pero si seria bueno que tome referencias para saber como se debe contruir el producto con referencias reales". Chained branch fix/d2f-19-provided-decisions on fix/d2f-18-skill-trigger.
- (2026-11-02) Desktop trial with v0.4.2 and the real invoicing prompt:
  - The skill loaded and the brief was built from the PDFs.
  - The palette, Geist/Geist Mono and the look were taken without asking; the palette was shown as a record, with only 4 AA pairs asked about.
  - 6 real category references were researched for flows, not look.
  - Three directions were proposed. B and C left the mockup's radius and elevation. That issue is S11 / T6.

  Minor notes:
  - Alegra and CONTPAQi had no per-product source link.
  - Swatch labels were unreadable on the 50/100 tones.
  - The style was stated in a paragraph, not one line.
- **L6** (2026-11-02) "si ajustemos eso, si le pasamos una referencia UI que no se salga de esa referencia". Chained branch fix/d2f-20-keep-provided-look on fix/d2f-19-provided-decisions.
- (2026-11-02) Desktop trial, continued on v0.4.2:
  - The file name and the team were asked separately.
  - The foundations were built with Light/Dark and density modes. The compact mode changed the card radius from 20 to 10, which S11 now forbids.
  - Components and Inicio (1440/390) were built from instances. The Requests log in DESIGN-PLAN worked.
  - Inicio was first offered for approval without the Verdict/Score/Polish/Elevate fields. When asked, the full loop ran correctly (29/36, polish bound 48 values, elevate kept).
  - A DESIGN.md.bak was left behind.
  - The impeccable detector cannot run in Desktop; it falls back to self-critique and declares it.
- **L7** (2026-11-02) "hazlo" (PR for S12). Chained branch fix/d2f-21-screen-loop-always on fix/d2f-20-keep-provided-look.
- **L8** (2026-11-03) "podemos hacer que las preguntas las haga a travez del form que luego manda con opciones? forzar eso cada vez que pregunte algo definido?" This came during the point 2 trial on v0.4.4 (brief built from the PDFs, three open definitions asked in text). Chained branch feat/d2f-22-question-forms on fix/d2f-21-screen-loop-always.
- (2026-11-03) Point 2 trial on v0.4.4, new chat and new folder:
  - #18: the skill loaded.
  - #19: palette, fonts and look were taken without asking; AA fixes were shown before and after; every reference had a source.
  - #20: three directions inside the look. B dropped the avatars and the Emisión column, which the agent itself flagged as a look deviation.
  - #17: a read-only question mid-chat wrote nothing and offered the change as a next step.
  - The impeccable detector ran this time (56 warnings).
  - The direction critique scored 25/40 and declared itself degraded. It then skipped questions and planned new product actions; that is S14.
- (2026-11-03) Point 3 trial on v0.4.6, new chat on the original folder, Inicio states from the plan's pending item:
  - The chat resumed from the plan, with no manual edits detected; the requests were logged as L14 and L15.
  - #22: forms carried the recommended option.
  - #23: product changes were asked in a multi-select form, and only the selected ones were applied.
  - #21: the review had all five fields, unprompted.
  - Deleting the old screens was asked first; they were moved to a Graveyard page.
  - #17: the high-risk color change was measured read-only, reported with Change/Reach/Undo/Smaller option, and cancelled.
  - Gaps, now S15: no Route and risk line in the final report (seen again after point 1); app-wide rules written only to DESIGN.md; a full timbres bar faked by painting the background; no recommended option in the high-risk form; a dependent "which green" question in the same form.
- (2026-11-03) L11, release decision: automatic GitHub Action. Backfill tag targets: the main merge that shipped each version; for 0.4.0–0.4.6, which reached main only as one chain, the reviewed PR head. All were checked with release.sh --dry-run: 0.1.0 1fb7416; 0.2.0 1018479; 0.3.0 d242c81; 0.3.1 984e1c2; 0.3.2 ddbd273; 0.3.3 47993eb; 0.3.4 ece450c; 0.4.0 3beb9b0; 0.4.1 fc8f83e; 0.4.2 43587d0; 0.4.3 e0dfa40; 0.4.4 6372f91; 0.4.5 f5c228a; 0.4.6 ba6d563; 0.4.7 16d7414.
- (2026-11-04) T3 (skill split) was deferred on advice: it risks triggering against the Figma skills and complicates the Desktop zips, for little gain (SKILL.md has 148 lines and references load on demand). The user picked the measurement scripts instead.
- **L12** (2026-11-04) "el T3 lo descartamos por ahora no es prioridad dividir".
- **L13** (2026-11-04) Next task: "Modo brownfield (Recomendado)". Writes to an adopted file: "Nada sin preguntar (Recomendado)". Branch feat/d2f-30-brownfield from main at 90b0d54 (PR #28 merged, v0.6.0 auto-released).
- **L14** (2026-11-04) v0.7.0 Desktop trial, step A. The prompt was "Revisa la pantalla principal de este archivo de Figma y dime qué mejorarías" with a Movie Ticket Booking App file. The plugin did not load ("Loaded Figma"; only get_screenshot, get_metadata and get_variable_defs ran). Fix chosen: "Sí, con la eval corrida (Recomendado)". Branch fix/d2f-31-review-trigger. First eval: the skill fired 3/3, but the copied grader required impeccable and PRODUCT.md. The traces showed the right behavior: a read-only Figma block with install steps and the seat note, and no write path. So the grader now checks the remote MCP URL and the Dev or Full note from preflight.md. It matches both review traces and not the no-fire trace. Rerun 3/3.
- **L15** (2026-11-04) Trial step A on v0.7.1, same prompt and file.
  - The skill loaded. `measure.js` ran against the real API: 23 unbound fills, 19 unstyled texts, contrast unmeasured on 19 texts over gradient or image.
  - The changes stayed read-only, and design fixes were kept apart from product additions (S14).
  - The question form marked a recommended option, and the report carried Route and risk.
  - Gap 1: no adoption summary and route "solo lectura". The read-only rule beat brownfield.md, as predicted by review advisory R2-read-only-adoption.
  - Gap 2: the report said the four lenses ran, without confirmed or refuted counts.
  - Decision: "Leer y mostrar; guardar al cambiar (Recomendado)". Branch fix/d2f-32-readonly-adoption.
- **L16** (2026-11-04) Desktop trial on v0.7.2.
  - Step A (review, Movie Ticket file): the adoption summary was at the top; route "archivo adoptado sin registrar, solo lectura"; 3 findings were measured; nothing was written to the folder (it stayed empty).
  - Step B (a copy, "Aumenta el espacio entre los chips de hora"):
    - Only 3 layers moved, and snapshot.js ran.
    - PRODUCT.md and DESIGN.md were written with scope: adopted, page_map and the snapshot; inferred fields were marked "not confirmed".
    - Route "archivo adoptado, cambio pequeño".
  - Gaps #1–#11 (S22).
- **L17** (2026-11-10) Desktop retrial on v0.7.3: a fresh copy of Movie Ticket, an empty folder d2-v0.7.3, the prompt "Aumenta el espacio entre los chips de hora: <URL>"; the user chose "Columnas parejas, 25 px".
  - Passed: the folder question came alone; then the adoption summary, the three brief questions in one form, and the change form with a preview. The wording was "11 measured, 26 not measurable". The lenses were proportional, with one refuted finding (Sáb emphasis) and one unresolved item (25 px is off the 10/20 scale). The Route and risk line was present. The files were written after the brief. DESIGN.md had no Don't rule.
  - Gaps #1–#4 (S23). The user: "si arma el siguiente PR con esos ajustes".
- **L18** (2026-11-10) Desktop trial on v0.7.4 (a fresh Movie Ticket copy, folder d2-v0.7.4). Verified: S23 #1–#4, meaning the closing opt-in form with "Nada por ahora", numeric lens counts, Accessibility run on the 44 px chip height, and "observed in the adopted Figma file" in PRODUCT.md; the high-risk confirmation recommended a smaller option. New gaps: S24 #1–#3, plus a recommended option that did not match the request (left out by the user). PR #33 merged (`ec8f7e4`).
- Context: the direction and gap mapping are in Engram obs 6224; the scope decision is in obs 6235. The idea list (handoff/Code Connect, brownfield, prototypes/FigJam, a11y audit, variants, responsive, motion, Figma quota, fonts in screenshots, direct commands, plugin evals) comes after the base.
- (2026-12-08) Advisory closure, checked in odd/tasks/consolidate-rules.md (L2): R3-001, R3-002, R3-003, R3-004 and R3-005 are fixed and guarded (run.sh section-scoped guards; the last file-wide `hr18` guard is now section-scoped too). R2-read-only-adoption is fixed by T15; the remaining sync tension is resolved there (read-only runs never sync). The second T1a round (locations only, no detail) and the S22/S23 deferred advisories were never recorded with IDs or claims, so they are closed as not actionable; any new advisory is recorded with its claim from now on.
