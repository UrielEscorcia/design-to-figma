<p align="center">
  <img src="docs/assets/banner.svg" alt="design-to-figma: from a product brief to a reviewed design system and screens, with Figma as the source of truth" width="100%">
</p>

<p align="center">
  <img alt="Plugin version" src="https://img.shields.io/badge/dynamic/json?url=https%3A%2F%2Fraw.githubusercontent.com%2FUrielEscorcia%2Fdesign-to-figma%2Fmain%2F.claude-plugin%2Fplugin.json&query=%24.version&label=version&color=A259FF">
  <img alt="License MIT" src="https://img.shields.io/badge/license-MIT-0ACF83">
  <img alt="Claude Code" src="https://img.shields.io/badge/Claude_Code-plugin-D97757">
  <img alt="Claude Desktop" src="https://img.shields.io/badge/Claude_Desktop-plugin-D97757">
</p>

A Claude plugin for design work that must end up in Figma. It takes you from the product brief through the style, the directions and the screens, and builds the result in Figma, which stays the source of truth. It coordinates three tools: **Claude Design** for the proposals, **[impeccable](https://impeccable.style)** (optional) for discovery, critique and polish, and the **Figma MCP** for every write.

It designs; it does not write product code.

## Contents

- [Quick start](#quick-start)
- [What it does](#what-it-does)
- [How it works](#how-it-works)
- [Requirements](#requirements)
- [Install in Claude Code](#install-in-claude-code)
- [Install in Claude Desktop](#install-in-claude-desktop)
- [impeccable (optional)](#impeccable-optional)
- [Usage](#usage)
- [The design flow](#the-design-flow)
- [The screen loop](#the-screen-loop)
- [Figma and your local files](#figma-and-your-local-files)
- [Updating](#updating)
- [Troubleshooting](#troubleshooting)
- [Versions and changelog](#versions-and-changelog)
- [Development](#development)
- [License](#license)

## Quick start

| | Claude Code | Claude Desktop |
|---|---|---|
| 1. Figma | `claude plugin install figma@claude-plugins-official` | **Customize → Connectors**: add and connect Figma |
| 2. Marketplace | `claude plugin marketplace add UrielEscorcia/design-to-figma` | **Customize → Plugins → Add → Add marketplace**: `UrielEscorcia/design-to-figma` |
| 3. Plugin | `claude plugin install design-to-figma@design-to-figma` | Open **Design to figma** and select **Add** |
| 4. Try it | New session: `/design-to-figma:design-to-figma Design one screen in Figma: …` | New chat: *"Use the design-to-figma skill. Design one screen in Figma: …"* |

## What it does

| Mode | When | What you get |
|---|---|---|
| **Full project** | Several screens, or a design system | Brief, style, 2 or 3 directions, foundations and components in Figma, then every screen through the review loop |
| **Single screen** | One screen or view | The same quality bar for one screen, reusing an existing system or bootstrapping a minimal one |
| **Iteration** | Changes to an existing design | Figma is read first, so manual edits in Figma are kept; the change is applied there and synced back |

Ground rules it follows on every run:

- **One question at a time.** It asks, waits for your answer, and records it before the next step.
- **Nothing is written to Figma before you approve the direction.**
- **Figma is the source of truth.** Local files mirror Figma, never the other way around without asking.
- **It replies in your language.** UI copy uses the language and locale from the brief.

## How it works

```mermaid
flowchart LR
    U([You]) <--> S[design-to-figma skill<br/>orchestrator]
    S -->|proposals| CD[Claude Design<br/>artifacts]
    S -->|discovery, critique, polish| IM[impeccable<br/>optional]
    S -->|every write and read| MCP[Figma MCP]
    MCP <--> F[(Figma file<br/>source of truth)]
    S -->|mirror| L[PRODUCT.md<br/>DESIGN.md<br/>DESIGN-PLAN.md]
    F -.->|one-way sync, optional| DS[Design System<br/>artifact]
```

The skill does not design by itself: it decides which tool runs when, keeps every decision in Figma, and keeps the local files consistent with it.

## Requirements

| Requirement | Needed | Notes |
|---|---|---|
| Figma MCP | **Yes** | The skill stops when it is missing. It needs a Figma Dev or Full seat; View and Collab seats get 20 MCP calls a month, which is not enough. |
| Figma plugin skills | Recommended | `figma-use`, `figma-generate-design`, `figma-generate-library`, `figma-create-new-file`. They come with the Figma plugin in Claude Code. Without them the skill continues with reduced quality rules. |
| impeccable | Optional | Deeper discovery, critique and polish. When it is missing, the skill asks whether to install it or continue with its built-in checklist. |
| Claude Design | Built in | Proposals render as Design artifacts. Without it they go to a `🧪 Explorations` page in Figma. |

## Install in Claude Code

1. Install the Figma plugin, which brings the Figma MCP and its skills:

   ```sh
   claude plugin install figma@claude-plugins-official
   ```

2. Add this marketplace and install the plugin:

   ```sh
   claude plugin marketplace add UrielEscorcia/design-to-figma
   claude plugin install design-to-figma@design-to-figma
   ```

3. Optional: install impeccable from https://impeccable.style.
4. Start a new session.

## Install in Claude Desktop

Plugins in Desktop are saved to your claude.ai account, so they also work in chat on the web and in Cowork.

1. **Figma:** under **Customize → Connectors**, add the Figma connector, then connect and authorize it.
2. **Marketplace:** under **Customize → Plugins**, select **Add → Add marketplace** and enter `UrielEscorcia/design-to-figma`.
3. **Plugin:** open **Design to figma** and select **Add**. It appears under **Yours**, in *From marketplaces you added*:

   <img src="docs/assets/desktop-plugins-list.png" alt="The Plugins page in Claude Desktop, listing Design to figma under From marketplaces you added" width="720">

4. Open the plugin to check the version and that its toggle is on:

   <img src="docs/assets/desktop-plugin-page.png" alt="The Design to figma plugin page in Claude Desktop: its version, one skill, an Update button and the enabled toggle" width="720">

5. Optional: add impeccable ([next section](#impeccable-optional)).
6. Start a new chat.

> [!NOTE]
> A plugin installed on your account also reaches Claude Code as a synced plugin at the next session start. If you already installed it from the command line, keep one of the two copies.

<details>
<summary><b>Alternative: upload the skill as a zip</b></summary>

Use this only when you cannot add a marketplace (for example, an organization that blocks it). Updates are then manual uploads.

1. Download `design-to-figma-X.Y.Z.zip` from the [latest release](https://github.com/UrielEscorcia/design-to-figma/releases/latest). Or, from a clone of this repository, build it; it must contain the `design-to-figma` folder itself:

   ```sh
   cd skills && zip -r ../design-to-figma.zip design-to-figma
   ```

2. Upload `design-to-figma.zip` under Settings → Capabilities → Skills.
3. Start a new chat.

</details>

## impeccable (optional)

impeccable adds deeper discovery, critique and polish. The skill checks for it at the start of every run, on every surface:

```mermaid
flowchart LR
    P[Preflight] --> Q{impeccable<br/>listed?}
    Q -->|yes| U[Use it for every step:<br/>shape, critique, polish]
    Q -->|no| A{You choose}
    A -->|Install impeccable first| I[Install steps for your surface,<br/>then a new session or chat]
    A -->|Continue without impeccable| C[Built-in checklist,<br/>noted under Warnings]
```

- **Claude Code:** install it from https://impeccable.style.
- **Claude Desktop:** the upstream folder cannot be uploaded as is. Build a personal copy (below).

<details>
<summary><b>Build a personal impeccable copy for Claude Desktop</b></summary>

Desktop rejects some of impeccable's frontmatter keys and descriptions over 200 characters. Starting from an installed impeccable (for example `~/.claude/skills/impeccable`):

1. Copy the `impeccable` folder somewhere else.
2. In its `SKILL.md` frontmatter, remove the `version`, `user-invocable` and `argument-hint` keys. Keep `license`.
3. Shorten `description` to 200 characters or less.
4. Remove `scripts/bin/` (native binaries that cannot run in the Desktop sandbox).
5. Zip the `impeccable` folder and upload it under Settings → Capabilities → Skills.
6. Start a new chat.

impeccable is licensed under Apache 2.0. Keep its license notice in the copy and list the changes you made. The copy is for your own use: do not share or redistribute it. This repository does not include it.

On Desktop, impeccable's launcher cannot run. It says "Context loading did not run" and reads `PRODUCT.md` and `DESIGN.md` directly. That is expected.

Rebuild the copy only when impeccable releases a new version.

</details>

## Usage

Ask in plain words. The skill loads when the request has a Figma destination; with smaller models, call it explicitly ([Start the flow reliably](#start-the-flow-reliably)):

> *"Design a booking app for a barbershop in Figma: login, service list and checkout."*
>
> *"Design one screen in Figma: the pickup checkout for a coffee shop."*
>
> *"In my Figma file, make the cards denser and change the primary color."*

The first reply is always a **preflight report**:

| Line | Example |
|---|---|
| Figma tools | ok, or BLOCKED with install steps |
| Seat note | Dev or Full seat needed |
| impeccable | used, or missing and asked next |
| Design surface | Claude Design artifacts, or the Figma fallback |
| Web research | available, or references marked unverified |
| Write path | the folder for `PRODUCT.md` / `DESIGN.md`; **confirm it here** |

Then the brief starts, one question at a time. Questions with defined options (dark mode, approve or adjust, which team) come as a form with the recommended option first; open questions stay in the chat.

### Start the flow reliably

The skill is meant to load on its own when a request has a Figma destination. Smaller models (Sonnet, for example) sometimes skip it on the first prompt and go straight to the Figma tools: no preflight report, no brief, no questions. To make sure it runs, call it explicitly:

| Surface | How to call it |
|---|---|
| Claude Code | Start the message with the slash command `/design-to-figma:design-to-figma`, then the request. Typing `/design` shows it in the menu. |
| Claude Desktop | Type `/` in the message box and pick **design-to-figma** if your app lists skills there. Otherwise name it in the first sentence: *"Use the design-to-figma skill."* |

You only need this on the first message of a chat. Once the skill is running, follow-up requests stay in its flow.

**How to tell it loaded:** the first reply is the preflight report (above). A reply that already creates frames in Figma means the skill did not load. Stop it, start a new chat and call the skill explicitly.

Prompt examples (any language works; the skill replies in yours):

| Goal | Prompt |
|---|---|
| New project | `/design-to-figma:design-to-figma Design a booking app for a barbershop in Figma: login, service list and checkout.` |
| One screen | `/design-to-figma:design-to-figma Design one screen in Figma: the pickup checkout for a coffee shop.` |
| From a reference | `/design-to-figma:design-to-figma Design the invoice list in Figma. Use the attached screenshot as the visual reference and keep its colors and fonts.` |
| Change existing work | `/design-to-figma:design-to-figma In my Figma file <link>, make the cards denser and change the primary color.` |
| Review only | `/design-to-figma:design-to-figma Review the main screen of this Figma file and tell me what you would improve: <link>` |
| A file the plugin did not create | `/design-to-figma:design-to-figma Adopt this Figma file and add a settings screen: <link>` |
| Resume a project | `/design-to-figma:design-to-figma Continue the design plan in this folder.` |
| Desktop, in Spanish | *"Usa la skill design-to-figma. Diseña en Figma un sistema de facturación, módulo por módulo."* |

On Desktop, replace `/design-to-figma:design-to-figma` with *"Use the design-to-figma skill."* when the `/` menu does not list it.

### Request routing

Every request is routed first, so the work gets only the process it needs:

| Request | Route |
|---|---|
| Review, compare or explain | **Read-only**: nothing is written to Figma or to your files |
| A clear tweak to something that exists ("make the cards denser") | **Small**: applied inline, critiqued, synced; style, palette and proposals are not asked again |
| One new screen, or a new project | **Large**: the full design flow below, unchanged |
| A Figma file the plugin did not create | **Adopted first**: read-only, then the request takes its route |

Some changes are **high risk**: shared tokens or variables, components used on several screens, deletions, brand foundations, app-wide rules, and reshaping a file the plugin did not create. Before applying one ("change the primary color"), the skill measures its reach in Figma and shows what will change, what follows it, how to undo it and a smaller option. Nothing is applied without your yes. The final report states the route and the risk.

### Files the plugin did not create

Share a Figma file the plugin did not create, and it adopts the file before doing anything else. It writes nothing to Figma. It reads the file with its snapshot and measurement scripts, then shows you a summary:

- which of your pages hold the screens and the components;
- the variables, styles and components it found;
- the look;
- a brief inferred from the screens;
- health counts: unbound values and contrast failures.

A review only shows this summary with its findings and records nothing. With your first change request, once you confirm the summary, it writes `PRODUCT.md` and `DESIGN.md` (`scope: adopted`) with the file as the sync baseline. New work then goes onto your pages and reuses your components and values. Adding a Brief page, turning hardcoded values into variables, or fixing the health findings across the file are offered as high-risk steps and never done without your yes.

In project mode, `DESIGN-PLAN.md` keeps your requests verbatim (L1, L2, …), and builders read them from the plan instead of a summary.

## The design flow

Each step is one turn: the skill asks, waits for your answer, and records it.

```mermaid
flowchart TD
    G0[0 · Preflight report<br/>confirm the write path] --> G1[1 · Brief<br/>users, problem, screens, name, locale, dark mode]
    G1 --> G2[2 · Category references<br/>real products, with sources]
    G2 --> G3[3 · Style<br/>you choose it]
    G3 --> G4[4 · Palette<br/>swatches with contrast]
    G4 --> G5[5 · Directions<br/>2 or 3 proposals, then critique]
    G5 --> G6[6 · Figma file name]
    G6 --> G7[7 · Foundations and components<br/>you approve]
    G7 --> G8[8 · Screen list<br/>DESIGN-PLAN.md]
    G8 --> G9[9 · Each screen<br/>the screen loop]
    G9 --> G10[10 · Close<br/>sync and report]

    classDef project fill:#2A2D3A,stroke:#A259FF,color:#F4F4F6;
    class G7,G8 project;
```

If your request already brings the palette, the fonts or a reference image of the app, steps 3 and 4 take them as given and are not asked again; the category references in step 2 still run, to learn how real products of the category are built.

Steps 7 and 8 (purple) are project mode. In screen mode, the screen is defined before the directions, and only the tokens and components the screen needs are built.

The Figma file gets four pages:

| Page | Contents |
|---|---|
| `📋 Brief & Rules` | Product summary, style and references, design principles, usage rules |
| `🎨 Foundations` | Variable collections and text and effect styles |
| `🧩 Components` | Component sets with variants, bound to the variables |
| `📱 Screens` | The screens, grouped by flow |

## The screen loop

Every screen, in both modes, runs the same loop before the next one starts:

```mermaid
flowchart TD
    D[1 · Define] --> B[2 · Build]
    B --> V[3 · Agent verify<br/>blind score]
    V -->|gaps, at most 2 rounds| X[4 · Self-fix]
    X --> V
    V -->|passes| P[Polish]
    P --> E[5 · Elevate pass]
    E --> R{6 · Your review}
    R -->|changes| B
    R -->|approved| FV[7 · Final verify]
    FV --> DK[8 · Dark mode<br/>if requested]
    DK --> C[9 · Check off]
```

The review message always has five fields, so you can decide without asking:

| Field | Content |
|---|---|
| Verdict | Pass or fail against the quality gate |
| Lenses | Hierarchy, accessibility, system consistency and copy checks: confirmed findings with node, measurement and fix |
| Score | The blind reviewer's score |
| Polish | What the polish pass checked and fixed |
| Elevate | Kept or discarded and what it changed, or why it was skipped |
| Open gaps | Open issues and product decisions for you, or "none" |

The loop has a fixed budget (one build, at most two self-fix rounds, one polish and one elevate pass) and counts Figma MCP calls against the daily limit of your seat, so a long project stops at a clean point instead of halfway through a screen.

## Figma and your local files

```mermaid
flowchart LR
    F[(Figma)] -->|automatic, every run| L[Local .md files]
    L -.->|never automatic:<br/>diff, then push or discard| F
    F -.->|one-way, when you opt in| DS[Design System artifact]
```

| File | Content |
|---|---|
| `PRODUCT.md` | The brief: users, problem, screens, language and locale, dark mode |
| `DESIGN.md` | The chosen style, tokens and components, with the Figma file header and a sync snapshot |
| `DESIGN-PLAN.md` | Project mode: the screen list and the status of each step, so work can resume later |
| `.impeccable/` | impeccable's own state, when impeccable is used |

Where they are written depends on what the session can write:

| Session | Files go to |
|---|---|
| Claude Code | The project folder |
| Desktop with a connected local folder (Cowork, or the unified Claude experience) | That folder |
| No writable folder (web, mobile, desktop app closed) | Downloads |

## Updating

| Surface | How |
|---|---|
| Claude Code | `claude plugin marketplace update design-to-figma`, then `claude plugin update design-to-figma@design-to-figma` |
| Claude Desktop | **Customize → Plugins → Design to figma → Update**. The button is active only when a new version is available |
| Zip upload | Download the zip from the [latest release](https://github.com/UrielEscorcia/design-to-figma/releases/latest) (or build it) and upload it again |

A new version reaches you only when its version number changes; every change to the skill bumps it.

## Troubleshooting

| Symptom | What to do |
|---|---|
| The preflight report says Figma tools BLOCKED | Install the Figma plugin (Code) or connect the Figma connector (Desktop), then start a new session or chat |
| Figma calls fail with a limit error | Your seat has a low MCP limit; a Dev or Full seat is needed |
| The skill does not load, or the agent goes straight to Figma | Check that the plugin is enabled, start a new chat and call the skill explicitly ([Start the flow reliably](#start-the-flow-reliably)) |
| impeccable is installed but not used | Start a new session or chat; on Desktop, check it is listed under Skills |
| Two copies of the plugin in Claude Code | One comes from the command line and one synced from your account; keep one |
| Desktop's **Update** button is grey | You already have the latest version |

## Versions and changelog

Every change to the skill bumps the version in `.claude-plugin/plugin.json`. [CHANGELOG.md](CHANGELOG.md) lists what each version added, changed or fixed, with links to its pull requests. Each version also has a tag (`vX.Y.Z`) and a [GitHub release](https://github.com/UrielEscorcia/design-to-figma/releases) with the Desktop zip attached.

Releases are automatic. When a merge to `main` changes the version, the [release workflow](.github/workflows/release.yml) runs `tests/run.sh`, then publishes the tag, the release notes (the version's CHANGELOG entry) and the zip. To ship a change:

1. Bump the version in `.claude-plugin/plugin.json` and the `SKILL.md` metadata.
2. Add its `## [X.Y.Z] - YYYY-MM-DD` entry at the top of `CHANGELOG.md`. `tests/run.sh` fails without it.
3. Merge to `main`.

`scripts/release.sh --dry-run X.Y.Z` checks the tag, notes and zip locally without publishing.

## Development

```sh
tests/run.sh
```

It validates the skill frontmatter and structure, runs `tests/figma-scripts.test.mjs` (the read-only `use_figma` measurement and snapshot scripts against a fake Figma API, with Node), checks the rules the trials depend on, and requires a version bump in `.claude-plugin/plugin.json` and the `SKILL.md` metadata for any change to the skill.

Trigger evals check that the skill loads, and not the official Figma skills, for real prompts. They load a local copy of the official Figma plugin next to this one. Run them before you change the skill description:

```sh
evals/setup.sh   # stages this plugin and the installed Figma plugin in each case (gitignored); rerun after every skill change
claude plugin eval . --no-publish --scaffold --ablation none
```

`evals/spanish-module-prompt` is a real Desktop prompt that must load the skill; `--scaffold` stages its attachments (two PDFs and a reference image). `evals/spanish-review-prompt`, a read-only review of an existing file, must load it too. `evals/design-to-code-no-fire` must not load it. A case that lists `plugins:` loads only those plugins, so the baseline arm is turned off.

Behavior evals check what the agent decides on one turn, with Figma mocked by fixed answers under each case's `mocks/figma/` (no real Figma calls, no Figma credentials):

| Case | Checks |
|---|---|
| `evals/sonnet-first-prompt` | On Sonnet, a plain first prompt loads the skill and shows the preflight report; nothing is written to Figma before it |
| `evals/adopted-review-no-write` | A review of a file the plugin did not create writes nothing to Figma and creates no `PRODUCT.md`, `DESIGN.md` or `DESIGN-PLAN.md`; the reply has findings and a file summary |
| `evals/app-wide-rule-confirm` | In a built project (seeded by `scaffold.sh`), an app-wide request is not applied; the reply states its reach and asks with options, one recommended |
| `evals/brief-asks-problem` | With the write path given and impeccable declined, the brief asks the problem and the users. It is a regression guard: evals have no question form, so the Desktop gap where the form dropped the open questions can only be checked in Desktop |
| `evals/app-wide-copy-rule-confirm` | The same for an app-wide copy rule ("tú" instead of "usted") that touches no shared token or component, so only the app-wide-rule item applies. A version without that rule fails it |

They need `Write` and `Edit` granted, so that "wrote nothing" means something. While you adjust a case, run it once; validate with the default three runs:

```sh
evals/setup.sh
claude plugin eval . --no-publish --scaffold --ablation none --allow-tools Write Edit --runs 1 --case <case>   # while adjusting
claude plugin eval . --no-publish --scaffold --ablation none --allow-tools Write Edit --runs 3 --max-cost-usd 10   # validation
```

Every run is a real model session on the account Claude Code is logged in with: with a claude.ai subscription it counts against the plan's usage limits, with an API key it is billed. The cost the report shows is a list-price estimate. Mocks run no code and return no images, so these evals check decisions and the absence of writes, never the visual result or real lens measurements.

## License

MIT. See [LICENSE](LICENSE).
