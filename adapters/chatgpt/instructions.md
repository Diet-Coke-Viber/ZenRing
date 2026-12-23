# Adapter: ChatGPT

## Install

**Custom GPT (recommended for the full protocol):** create a GPT, put the trigger +
pointer (or the lite text) in Instructions, and upload `core/arena.md` as a knowledge
file. Knowledge files are read on demand, so the full protocol fits.

**Plain chat:** paste `core/arena-lite.md` at the start of a conversation, or put the
trigger line in your custom instructions and paste the lite text when you activate.

## Instructions snippet

```markdown
## Arena Mode

Trigger: a message containing `-=-=-=` (or `arena on`).

When triggered, follow the Arena Mode protocol from the attached knowledge file
(arena.md), or the pasted lite version. It is the head constitution for the
conversation while Arena Mode is active. Start with the `ARENA ACTIVE` format.

Shortcuts: `/*` build · `-+` end (only way to exit) · `q<N>` investigator count ·
`123123123` Death Battle · `qweqweqwe` End Round.
```

## Notes for this platform

- **Tier 2** with Code Interpreter / file tools: investigations run sequentially,
  each dossier sealed before the next.
- **Tier 3** in ordinary chat: keep N small and use the lite version.
- Custom instructions have tight character limits on many plans; keep the snippet
  short and put the bulk in the knowledge file or the first message.
