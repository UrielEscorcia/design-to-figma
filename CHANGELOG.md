# Changelog

All notable changes to the design-to-figma plugin. The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and the project uses [Semantic Versioning](https://semver.org/). Every version has a tag (`vX.Y.Z`) and a GitHub release with the Desktop zip attached.

## [0.7.7] - 2026-12-10

### Fixed
Gaps from the v0.7.6 Desktop trial (Sonnet on a new project; Opus on an adopted file with an app-wide rule and a small spacing change), each fixed once at its root cause:
- **Brief.** A new `references/brief.md` is the single list of brief fields: users and problem are always asked as open questions in the chat, the name may come with suggestions (one recommended), and locale and dark mode use the form. The trial never asked the problem and later wrote it to `PRODUCT.md` as inferred. `PRODUCT.template.md` has a Problem section.
- **Small changes.** The lenses that cover a change always run, with the refuter; a change is never skipped as too small (letter case and copy included). The report keeps every field, with the lens line and numeric counts. The trial skipped the lenses "porque solo cambiaron mayúsculas" and dropped report fields.
- **Questions and reports.** A report that comes before a question (preflight, adoption summary, high-risk confirmation) is written in the chat, and the form holds only the question. The trial put both reports inside the form header. A high-risk confirmation names the item and its title. Every run ends with the next-step question in the form; on an adopted file that is the opt-in form.
- **Adoption.** measure.js is never skipped. `DESIGN.md` records its counts in a new Health section and stores the Sync snapshot. The trial wrote "Health (measured at adoption)" with no counts and no snapshot.

### Added
- Behavior eval `brief-asks-problem`, a regression guard: with no question form in an eval the brief is written as text, so it passes on v0.7.6 too. The form-dependent brief gap and the small-change lens skip are validated in Desktop.
- `sonnet-first-prompt` mocks `get_metadata` and `get_screenshot`, so its preflight is not blocked.

## [0.7.6] - 2026-12-08

### Changed
Rule consolidation after the v0.7.1–v0.7.5 trial fixes. Contradicting rules now agree:
- An app-wide rule is high-risk item 5: its reach is measured and it is applied only after the user confirms (it was recorded and applied without asking).
- A small change runs the critique lenses that cover it, with the refuter, plus the checklist (routing.md said the checklist only).
- An adopted file's brief asks users, problem and dark mode; the UI language and locale are inferred from the copy and recorded as observed.
- Read-only runs never sync Figma → local. The Risk line has one format, `Risk: item N (<title>: reason)`. Route labels (`adopted, then …`, `adopted (not recorded), then …`) are defined once in routing.md, and "record the adoption" is routed as a change.
- Hard Rule 18 treats each large-route gate as one step and is shorter (257 → 204 words).
- A re-verify uses the critique-lenses.md lens selection. A direction may vary the amount of accent only without a provided look. The dark-mode checklist covers Light and Dark up front.
- The File name gate, the collection modes and the claude.ai/design ban have one home each; the other files point to them.
- Page enumeration and the variable and style reads point to snapshot.js instead of a hand-written script.

### Removed
- The claude.ai/design closing date. The ban stays (Hard Rule 6).

### Fixed
- A garbled sentence in critique-lenses.md (shared renders) and a "step 3" reference in style-discovery.md that meant section 3.

## [0.7.5] - 2026-11-10

### Fixed
Gaps found in the v0.7.4 Desktop trial (spacing and touch-target changes on a copy of a file the plugin did not create):
- The System consistency lens compares every value a change introduces with the scale recorded before the change, and reports an off-scale value at P2 even when the user chose it. The trial reported 0 findings for 28, 26 and 16 px on a 10/20 scale.
- A value one change introduced never becomes a `DESIGN.md` frontmatter token. It is described in Layout and becomes a token only through an opt-in. The trial added `date-to-time-gap: 28px` and `showtime-chip-height: 44px`.
- The Risk line names the item by its number and title exactly as listed in `routing.md`. The trial reported "item 2 (touch target resize)" for an item 6 opt-in.

## [0.7.4] - 2026-11-10

### Fixed
Gaps found in the v0.7.3 Desktop retrial (a small change on a copy of a file the plugin did not create):
- A change run on an adopted file ends with one next-step question form that offers the opt-ins (tokenizing, components, health fixes such as 44 px touch targets), each marked high risk. The trial left them as warnings and a prose suggestion.
- The report gives the lens counts as numbers, zeros included.
- Resizing a tappable element counts as a touch-target change, so the Accessibility lens runs. The trial narrowed chips from 70 to 50 px without it.
- The palette, type and look of an adopted file are recorded as observed in the file, never as provided by the user.

## [0.7.3] - 2026-11-04

### Fixed
Gaps found in the v0.7.2 Desktop trial on a file the plugin did not create (a review, then a small change on a copy):
- Questions from different steps are never put in one form. The order is preflight (write path), adoption (summary and brief), the change itself, then the next step, each in its own form and turn (Hard Rule 18). The trial bundled the write path with the change question, and two dependent scope questions after a review.
- A read-only review of an adopted file ends with one next-step question that offers to record the adoption. Opt-ins appear there only marked high risk.
- A change request on an adopted file shows the adoption summary and asks the brief before writing `PRODUCT.md`/`DESIGN.md`. Inferred answers are never written in place of asking.
- Opt-ins in an adopted file (turning chips into a component, tokenizing) are offered in a question form, each marked high risk, never as an open question.
- `snapshot.js` runs unchanged, never as a rewritten script, and its output shape is kept.
- A value read from a screenshot is called estimated, never measured.
- Position, spacing and size changes run the covering lenses. The trial skipped them as "a position change".
- A choice made for one change is not written as a Do or Don't rule.

## [0.7.2] - 2026-11-04

### Fixed
- A read-only first request on a file the plugin did not create now runs the adoption reads (`snapshot.js`, `measure.js`) and puts the adoption summary in the answer, recording nothing. In the v0.7.1 Desktop trial, a review skipped the adoption entirely: the read-only rule (no local writes) overrode the adoption, which ended with writing `PRODUCT.md`/`DESIGN.md`. The files are now written with the first change request, and the route reads `adopted (not recorded), then read-only`.
- The report's quality passes give the lens finding counts after the refuter (confirmed, refuted, unverifiable), or say that the refuter did not run and why.

## [0.7.1] - 2026-11-04

### Fixed
- Review prompts load the skill. In the v0.7.0 Desktop trial, "Revisa la pantalla principal de este archivo de Figma…" loaded only the official Figma skill, so the adoption, the measurement scripts, the lenses and the report never ran. The description named design and change but not review; it now says "design, change or review". A new trigger eval, `evals/spanish-review-prompt`, uses that prompt verbatim.

## [0.7.0] - 2026-11-04

### Added
- Brownfield adoption (`references/brownfield.md`). A Figma file the plugin did not create is adopted read-only before the request runs. It is read with `snapshot.js` and `measure.js` and a few screenshots. The user confirms a summary: the page map, the system inventory, the look, an inferred brief and health counts. Then `PRODUCT.md` and `DESIGN.md` are written with `scope: adopted`, and the snapshot becomes the sync baseline.
- Work in an adopted file keeps the file's own pages and reuses its components and values. Its look counts as provided, so style discovery is not asked. Without a Brief page, app-wide rules go to `DESIGN.md` only.
- High-risk item 6 (adopted file structure): adding pages, tokenizing hardcoded values or reshaping content the request did not name in an adopted file needs the measured-reach confirmation.

## [0.6.0] - 2026-11-04

### Added
- `assets/scripts/measure.js` is a read-only `use_figma` script that measures several frames in one call. It reports text contrast from resolved variables (mode, opacity and translucent text composited over its background), the text-size floor, touch targets, values not bound to a variable or style, and frames that look like detached components. The critique lenses and the refuter use it as their evidence.
- `assets/scripts/snapshot.js` is a read-only `use_figma` script that returns the sync snapshot (pages, frames, components, styles and variable values per mode, sorted) in one call.
- `tests/figma-scripts.test.mjs` runs both scripts against a fake Figma API, so they are tested without a Figma file or any MCP call. `tests/run.sh` runs it when Node is available.

## [0.5.0] - 2026-11-04

### Added
- Four critique lenses (`references/critique-lenses.md`): hierarchy and readability, accessibility, system consistency, and copy and UX. Each finding needs evidence (node ID, screenshot, rule, measured value, severity) or it is dropped.
- A refuter re-measures every P0/P1 lens finding with a read-only Figma script. Only confirmed findings count for the quality gate and the fix batch; unverifiable ones stay at P2.
- Lenses run in proportion to the change: all four on new screens and the final cross-screen review, and only the covering lenses on small changes. The screen review gets a **Lenses** field.

## [0.4.7] - 2026-11-03

### Fixed
- Every report carries the full Output Contract, small and read-only runs included. No field is dropped, Route and risk comes first, and Pending conflicts is always present. ([#24](https://github.com/UrielEscorcia/design-to-figma/pull/24))
- App-wide rules are written to `DESIGN.md` and the Brief page without asking. (#24)
- Component states and variants are never faked (painted backgrounds, overlays, detaching). The agent adds the variant or reports the gap. (#24)
- Every question form marks a recommended option, high-risk decisions included. A question that depends on another answer waits for a later turn. (#24)

## [0.4.6] - 2026-11-03

### Fixed
- Critique fixes are split into design fixes, which are applied, and product additions, which are asked in one multi-select form and built only when accepted. This covers every critique, the chosen-direction critique included. ([#23](https://github.com/UrielEscorcia/design-to-figma/pull/23))

## [0.4.5] - 2026-11-03

### Added
- Hard Rule 18: questions with defined options go through the surface's question form (`AskUserQuestion` in Claude Code, the options form in Desktop), with the recommended option first. Each form holds one gate. ([#22](https://github.com/UrielEscorcia/design-to-figma/pull/22))

## [0.4.4] - 2026-11-02

### Fixed
- Every screen in `📱 Screens`, system test screens included, runs the full screen loop before approval. ([#21](https://github.com/UrielEscorcia/design-to-figma/pull/21))
- No backup or temporary files (`.bak`, `.orig`, `.tmp`) are left in the user's folder. (#21)

## [0.4.3] - 2026-11-02

### Fixed
- Directions stay inside a UI reference the user provided. Only structure, hierarchy and density vary; radius, elevation, color use, type and imagery are kept. ([#20](https://github.com/UrielEscorcia/design-to-figma/pull/20))

## [0.4.2] - 2026-11-02

### Added
- A palette, typography or look already given in the request or its attachments is recorded as provided by the user and never asked again. Category references still run, to learn how real products are built. ([#19](https://github.com/UrielEscorcia/design-to-figma/pull/19))

### Fixed
- A provided palette gates the directions until its pairs that fail AA are resolved. (#19)
- `evals/setup.sh` explains a missing Figma plugin instead of exiting silently. (#19)

## [0.4.1] - 2026-10-31

### Fixed
- The skill loads before the official Figma skills: its description is now a MANDATORY first step, in any language, before attachments or any Figma tool. ([#18](https://github.com/UrielEscorcia/design-to-figma/pull/18))

### Added
- Trigger evals (`claude plugin eval`) with a real Desktop prompt that must load the skill and a design-to-code prompt that must not. (#18)

## [0.4.0] - 2026-10-30

### Added
- Request routing (`references/routing.md`). Read-only requests write nothing, small changes run inline, and new screens and projects keep the full flow. High-risk changes (shared tokens, shared components, deletion, brand foundations, app-wide rules) are applied only after the user confirms their measured reach. ([#17](https://github.com/UrielEscorcia/design-to-figma/pull/17))
- `DESIGN-PLAN.md` keeps the user's requests verbatim (L1, L2…), and builders read them by reference. (#17)
- The report starts with a Route and risk line. (#17)

### Changed
- README redesign with a contents menu, diagrams and the Desktop marketplace install. ([#16](https://github.com/UrielEscorcia/design-to-figma/pull/16))

## [0.3.4] - 2026-10-29

### Added
- README with install and usage for Claude Code and Claude Desktop, including the impeccable repack for Desktop. ([#12](https://github.com/UrielEscorcia/design-to-figma/pull/12))

## [0.3.3] - 2026-10-29

### Fixed
- The preflight report is its own message and confirms the write path. A missing impeccable is asked as its own question. ([#11](https://github.com/UrielEscorcia/design-to-figma/pull/11))

## [0.3.2] - 2026-10-28

### Fixed
- One gate per turn, and a complete screen review message (verdict, score, polish, elevate, open gaps). ([#10](https://github.com/UrielEscorcia/design-to-figma/pull/10))

## [0.3.1] - 2026-10-28

### Added
- Blind screen scoring and an elevate pass in the screen loop. ([#9](https://github.com/UrielEscorcia/design-to-figma/pull/9))

### Fixed
- Platform font swap handled structurally and left to the user's Figma desktop app. (#9)
- An agreed definition is required for each screen, and the agent asks before adding product features. (#9)

## [0.3.0] - 2026-10-27

### Added
- Category research and palette confirmation gates before any direction. ([#8](https://github.com/UrielEscorcia/design-to-figma/pull/8))

## [0.2.0] - 2026-10-18

### Added
- Quality gate, per-screen loop, `DESIGN-PLAN.md` tracker and optional dark mode. ([#4](https://github.com/UrielEscorcia/design-to-figma/pull/4), [#5](https://github.com/UrielEscorcia/design-to-figma/pull/5))
- One-way sync from Figma foundations to a Claude Design System artifact. ([#6](https://github.com/UrielEscorcia/design-to-figma/pull/6))
- Version bump enforcement in `tests/run.sh`. ([#7](https://github.com/UrielEscorcia/design-to-figma/pull/7))

## [0.1.0] - 2026-10-16

### Added
- First release: plugin manifests, the `design-to-figma` orchestrator skill (Claude Design, impeccable and the Figma MCP, with Figma as the source of truth) and skill validation tests. ([#1](https://github.com/UrielEscorcia/design-to-figma/pull/1), [#2](https://github.com/UrielEscorcia/design-to-figma/pull/2), [#3](https://github.com/UrielEscorcia/design-to-figma/pull/3))
