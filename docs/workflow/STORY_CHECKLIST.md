# Story checklist

One story = one commit. Steps:

1. **Read** the story and every acceptance criterion. If it needs something
   from Fred first (a decision, a device, permission to write to Discogs),
   stop and ask.
2. **Build and test.** Code plus tests for new behaviour: unit tests for logic,
   widget tests for UI. No features or abstractions the AC do not ask for.
3. **Check.** `tool/ci_local.sh` must be green (`--skip-ios` only if iOS is
   untouched).
4. **Walk the AC.** For each criterion, name the code and the test that cover
   it. Anything uncovered: back to step 2.
5. **Commit once:** `Resolved: US-xxx: <short title>`, containing
   - the code and tests;
   - the version bump in `pubspec.yaml` and a `CHANGELOG.md` entry
     (ADR-0003; skip both for docs/tooling-only stories);
   - `**Status: ✅ Resolved (YYYY-MM-DD)**` in the story file.
6. **Report to Fred**: what changed, what to check by hand (on a
   device, Dutch texts), and anything left open.

Commit or push only when asked; a finished story counts as asked to commit,
pushing always needs a separate yes.
