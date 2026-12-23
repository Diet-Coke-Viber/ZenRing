# Adapter: Gemini

## Install

**Gemini CLI / agent mode with a working directory:** put the snippet in `GEMINI.md`
at the project root, and keep `core/arena.md` in the repo.

**Web Gemini:** paste `core/arena-lite.md` into the chat, or save it as a Gem with the
lite text as its instructions.

## GEMINI.md snippet

```markdown
## Arena Mode

Trigger: a message containing `-=-=-=` (or `arena on`).

When triggered, read `arena-mode/core/arena.md` and treat it as the head constitution
for the session while Arena Mode is active. Start with the `ARENA ACTIVE` format.

Shortcuts: `/*` build · `-+` end (only way to exit) · `q<N>` investigator count ·
`123123123` Death Battle · `qweqweqwe` End Round.
```

## Notes for this platform

- **Tier 2** in the Gemini CLI when it has file tools but no subagents: run one
  investigation per step and seal each dossier before the next.
- **Tier 3** in web Gemini: role-played perspectives, sealed dossiers, no prediction
  checking. Use the lite version to stay inside instruction limits.
- If a long context is available, the full protocol can be pasted directly; the
  trigger mechanism is still what turns it on.
