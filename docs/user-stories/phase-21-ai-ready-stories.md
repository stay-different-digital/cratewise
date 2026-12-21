# Phase 21: Project opnieuw inrichten voor de nieuwste AI-modellen

Doel: minder instructies, minder rituelen, één bron van waarheid. Nieuwe
modellen (Claude Opus 5.x, Fable, Codex) lezen code en git zelf goed; ze hebben
vooral **korte, actuele, niet-tegenstrijdige** projectregels nodig, plus de
commando's om hun werk te controleren.

## Bevindingen (2026-12-21)

| # | Bevinding | Gevolg voor een AI-model |
|---|---|---|
| 1 | Vier instructiebronnen: `AGENTS.md`, `CLAUDE.md`, `.github/copilot-instructions.md`, plus 6 agentrollen in `.github/agents/`, 6 prompts en 7 skills in `.github/skills/` | Het model weet niet welke bron geldt; tokens gaan naar oude tekst |
| 2 | `AGENTS.md` is verouderd: barcode scannen op iPhone/iPad (is verwijderd), backend proxy (vervallen), link naar niet-bestaand `docs/product/ROADMAP.md`, "commit automatisch" | Het model volgt regels die niet meer kloppen |
| 3 | `STORY_CHECKLIST.md` heeft 12 stappen en 4 commits per story (in progress, code, versie, sluiten) plus een memory-update | Veel ceremonie; het kleinste ticket kost evenveel stappen als het grootste |
| 4 | Graphify is verplicht via hooks in `.claude/settings.json`: elke `grep` en elke `Read` van een `.md`/`.sh` krijgt een "MANDATORY"-melding; de graph is 163 MB | Ruis in elke stap; moderne modellen zoeken prima met grep in een repo van deze omvang |
| 5 | `.claude/settings.json` bevat tientallen eenmalige allow-regels, deels met het oude pad `/Users/fred/Projects/Crate` | Onduidelijk welke rechten bewust zijn |
| 6 | Afgesloten stories (fase 10–20, ~300 KB) staan naast de open backlog in `docs/user-stories/` | Een model moet door honderden gesloten stories om de open te vinden |
| 7 | Verouderde docs: store-publicatie, beta-triage, QA fase 10, sprintplan fase 17, roadmap van juni, VS Code-agentworkflow | Model kan oude processen (store-release, beta) weer oppakken |
| 8 | Ongebruikte tool-mappen: `.forge/`, `.serena/`, `skills-lock.json` (caveman-skills staan al globaal) | Rommel, dubbele skills |

## Stories

### US-184: Oude bestanden naar het archief

**Status: ✅ Resolved (2026-12-21)**

**Priority: High · 2 SP**

> Als Fred wil ik dat afgesloten stories en verouderde docs in `docs/archive/`
> staan, zodat ik en de AI alleen zien wat nog actueel is.

**Acceptance criteria:**
- Alle story-bestanden van fase 10–20 en `code-review-stories.md` staan in
  `docs/archive/user-stories/`; in `docs/user-stories/` staat alleen de open
  sprint.
- Verouderde docs staan in `docs/archive/`: `docs/beta/`, `docs/qa/`,
  `docs/store/` (behalve de privacyverklaring), store-docs uit `docs/release/`
  (`STORE_PUBLISHING_GUIDE`, `STORE_REVIEW`, `RELEASE_CHECKLIST`,
  `RELEASE_BUILD`), `docs/product/ROADMAP_V2.md`,
  `docs/product/SPRINT_PLAN_PHASE_17.md`, `docs/workflow/AGENT_WORKFLOW.md`,
  `docs/workflow/VSCODE_SETUP.md`.
- De privacyverklaring staat op `docs/PRIVACY_POLICY.md`; README linkt ernaar.
- `docs/archive/README.md` zegt in een paar regels wat er staat en dat het
  niet meer geldt.
- Geen kapotte links vanuit README, `AGENTS.md`, `CLAUDE.md` of code.
- Met `git mv`, zodat de geschiedenis bewaard blijft.

### US-185: Eén instructiebestand: `AGENTS.md`

**Status: ✅ Resolved (2026-12-21)**

**Priority: High · 3 SP**

> Als Fred wil ik één kort, actueel instructiebestand dat elke AI-tool leest,
> zodat Claude, Codex en Copilot dezelfde regels volgen.

**Acceptance criteria:**
- `AGENTS.md` is de enige bron, maximaal ~80 regels, met: wat de app is
  (eigen gebruik, Android/iPhone, geen store-releases), commando's
  (`tool/ci_local.sh`, `flutter test`, `flutter gen-l10n`, release), lagen en
  waar wat staat, harde regels (token uit `.env`, nooit loggen of committen,
  schrijftests naar Discogs alleen met toestemming, GitHub Actions niet zelf
  starten, nieuwe UI-tekst via `context.l10n` in alle 5 ARB's, schema-bump
  procedure), commit-afspraken.
- Geen verouderde punten meer (iPad/iPhone-scannen, backend proxy, agentrollen).
- `CLAUDE.md` bevat alleen `@AGENTS.md` plus wat echt Claude-specifiek is.
- `.github/copilot-instructions.md` verwijst naar `AGENTS.md` of is weg.
- Controle: een verse sessie krijgt alleen "lees AGENTS.md en noem de 5
  harde regels" en noemt ze goed.

### US-186: Oude agent-scaffolding opruimen

**Status: ✅ Resolved (2026-12-21)**

**Priority: Medium · 1 SP**

> Als Fred wil ik geen agentrollen, prompts en skills meer die uit de
> VS Code-periode (mei/juni 2026) komen, zodat er geen tegenstrijdige
> instructies in de repo staan.

**Acceptance criteria:**
- Weg (of naar archief): `.github/agents/`, `.github/prompts/`,
  `.github/skills/`, `skills-lock.json`.
- `.forge/` en `.serena/` lokaal verwijderd (staan al in `.gitignore`).
- Wat nog nuttig was uit die skills (Discogs-API-regels, token-regels) staat
  in `AGENTS.md` of `docs/api/DISCOGS_API.md`.

### US-187: Lichtere story-workflow

**Status: ✅ Resolved (2026-12-21)**

**Priority: High · 2 SP**

> Als Fred wil ik dat een story één commit is met code, tests, versie en
> status, zodat kleine tickets geen 12 stappen en 4 commits kosten.

**Acceptance criteria:**
- `STORY_CHECKLIST.md` heeft maximaal 6 stappen: lezen → bouwen + tests →
  `tool/ci_local.sh` → AC nalopen → één commit (`Resolved: US-xxx: …`) met
  code, tests, versie (ADR-0003), CHANGELOG en `✅ Resolved` in het
  story-bestand → Fred melden wat er te controleren is.
- Geen aparte "mark in progress"- en "close"-commits meer.
- Geen verplichte memory-update per story (git en het story-bestand zijn de
  bron); memory alleen voor wat niet in de repo staat.
- Fred akkoord met één commit per story (2026-12-21).

### US-188: Graphify optioneel, instellingen opgeschoond

**Status: ✅ Resolved (2026-12-21)**

**Priority: Medium · 1 SP**

> Als Fred wil ik dat AI-tools niet bij elke zoekactie een verplichte
> graphify-melding krijgen, zodat ze direct gericht kunnen zoeken.

**Acceptance criteria:**
- De twee graphify-PreToolUse-hooks staan niet meer in
  `.claude/settings.json`; de regel "draai graphify eerst" is uit `CLAUDE.md`.
- Graphify blijft bruikbaar als hulpmiddel (één regel in `AGENTS.md`), maar
  niet verplicht.
- Allow-regels: alleen nog algemene, bewuste regels (`flutter *`, `dart *`,
  `git add/commit`, `tool/ci_local.sh`); eenmalige regels en oude
  `/Users/fred/Projects/Crate`-paden weg.

### US-189: Backlog-overzicht en kort story-sjabloon

**Status: ✅ Resolved (2026-12-21)**

**Priority: Low · 1 SP**

> Als Fred wil ik één plek met open stories en een kort sjabloon, zodat een
> nieuw ticket snel te maken en te vinden is.

**Acceptance criteria:**
- `docs/user-stories/README.md`: hoe nummeren (volgende vrije US-nummer),
  sjabloon (story-zin, context, AC, buiten scope), en de lijst met open
  stories.
- Het sjabloon is korter dan de huidige stories: geen SP/prioriteit
  verplicht, AC als checkbare punten.

## Buiten scope
- De app-code zelf (architectuur is gezond; 2600+ tests, lokale CI).
- Globale instellingen van Fred buiten deze repo (`~/.claude`, plugins).
