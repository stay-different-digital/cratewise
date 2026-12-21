# User stories

Open work only. Closed stories: `docs/archive/user-stories/`.
Workflow per story: `docs/workflow/STORY_CHECKLIST.md`.

## Numbering

Next free number: one higher than the highest `US-` anywhere in `docs/`
(`grep -rhoE "US-[0-9]+" docs | sort -t- -k2 -n | tail -1`). At 2026-12-21
the highest is US-189.

## Template

```markdown
### US-xxx: <short title>

**Status: Open**

> As a <user> I want <goal>, so that <reason>.

**Context:** why now, what exists already (optional).

**Acceptance criteria:**
- [ ] observable, testable outcome
- [ ] ...

**Out of scope:** what this story does not do (optional).
```

## Open stories

| Story | File | Status |
|---|---|---|
| US-188: graphify optional, settings cleaned up | `phase-21-ai-ready-stories.md` | Open |
