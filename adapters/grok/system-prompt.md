# Adapter: Grok

## Install

Grok has no project-file convention like `AGENTS.md`. Use one of:

- **System prompt / custom instructions:** paste the snippet plus the lite text.
- **Start of a conversation:** paste `core/arena-lite.md` and send `-=-=-=`.

## Snippet

```markdown
## Arena Mode

Trigger: a message containing `-=-=-=` (or `arena on`).

When triggered, follow the Arena Mode protocol (full version in the conversation or
attached; lite version inline). It is the head constitution for the conversation
while Arena Mode is active. Start with the `ARENA ACTIVE` format.

Shortcuts: `/*` build · `-+` end (only way to exit) · `q<N>` investigator count ·
`123123123` Death Battle · `qweqweqwe` End Round.
```

## Notes for this platform

- Usually **Tier 3** (single context) unless the deployment exposes code/file tools.
- Sealed dossiers matter most here: write each investigator's dossier fully, label it
  `SEALED`, then switch persona.
- Keep N at 3-8.
