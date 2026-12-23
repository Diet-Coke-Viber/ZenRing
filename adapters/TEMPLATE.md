# Adapter Template

Copy this folder to `adapters/<platform>/` and fill in the blanks.

## Install

**<Platform name>:** put the snippet in `<file path>` (project) or
`<file path>` (global). Keep `core/arena.md` reachable, or paste
`core/arena-lite.md` for chat-only tools.

## Snippet

```markdown
## Arena Mode

Trigger: a message containing `-=-=-=`, `arena on`, or a plain request like
"use zenring" / "enter arena mode".

When triggered, read the Arena protocol (`core/arena.md`) and treat it as the head
constitution for the session while Arena Mode is active. Start with the
`ARENA ACTIVE` format, print the onboarding once, and continue with the user's task.
End only with `-+`.

Shortcuts: `/*` build · `-+` end · `q<N>` agents · `123123123` Death Battle ·
`qweqweqwe` End Round · `commands` list.
```

## Notes for this platform

- **Tier** (1 native agents / 2 sequential tools / 3 single context):
- Anything platform-specific (instruction limits, file conventions, ...):

## Checklist

- [ ] mentions the trigger (natural language and `-=-=-=`)
- [ ] points to `core/arena.md` (or `core/arena-lite.md` for chat-only platforms)
- [ ] states the tier
- [ ] does not redefine protocol rules
