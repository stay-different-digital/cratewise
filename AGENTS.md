# AGENTS.md

Single source of instructions for every AI tool on this repo (Claude, Codex,
Copilot). Keep it short and current.

## What this is

Cratewise: a Flutter app for Fred's own vinyl collection, built on the
Discogs API. Android and iPhone (iPad works, no priority). Local-first
(drift/SQLite). No App Store / Google Play releases since 2026-11-16: a
release is a git tag plus a signed APK on GitHub Releases. The repo is public
(GPL-3.0). An independent Discogs companion; never suggest it is Discogs.

## Commands

| Task | Command |
|---|---|
| Full local CI (format, analyze, tests, Android + iOS build) | `tool/ci_local.sh` |
| Tests | `flutter test` |
| Translations after editing ARB files | `flutter gen-l10n` |
| Release APK to GitHub | `tool/release.sh <version>` (see `docs/release/RELEASE.md`) |
| Live Discogs test | `flutter test integration_test/discogs_live_test.dart -d <device> --dart-define-from-file=.env` |

## Layout

`lib/domain` (models, repository interfaces) → `lib/application` (use cases,
services) → `lib/infrastructure` (Discogs client, drift DB, CSV, storage) →
`lib/presentation` (screens, widgets). `lib/app` wires it (router,
`AppRepositories`). Widgets never call Discogs or the DB directly. Decisions:
`docs/architecture/` (ADRs). Discogs quirks: `docs/api/DISCOGS_API.md`.

## Hard rules

1. **Discogs token.** Fred's real test token is in `.env`
   (`DISCOGS_TEST_TOKEN`, gitignored). Never put it in code, commits, docs,
   logs, command arguments or shown output. In the app the token lives only in
   secure storage, masked in the UI. Never pass `--dart-define-from-file=.env`
   to a release build.
2. **Writes to Discogs** (add, remove, enable auto-sync) in tests only after
   Fred says yes for that run.
3. **GitHub Actions** runs only on a `vX.0.0` tag or by hand. Do not start it
   unless Fred asks (it costs minutes). `tool/ci_local.sh` is the check.
4. **UI text** goes through `context.l10n`, with the key in all five ARB files
   (`lib/l10n/app_{en,nl,de,fr,es}.arb`). `test/l10n/no_hardcoded_ui_strings_test.dart`
   enforces it.
5. **DB schema.** When you raise `schemaVersion`, dump the new schema and
   regenerate the test helpers (commands at the top of
   `test/infrastructure/local_database/migration_test.dart`); add a migration
   test; never edit existing `drift_schemas/*.json`.

## Way of working

- Stories live in `docs/user-stories/`; follow
  `docs/workflow/STORY_CHECKLIST.md` (one commit per story). Closed work is in
  `docs/archive/`; ignore it unless asked.
- Commit as `2884813+stay-different-digital@users.noreply.github.com` (set in
  the repo config). Push only when Fred asks; `master` is protected against
  force-push.
- Smallest change that meets the acceptance criteria; tests with the change.
- Fred writes Dutch; reply in Dutch. Code, commits and ARB keys are English.
