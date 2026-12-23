# ZenRing

ZenRing ships **Arena Mode**, a prompt protocol that makes an AI agent investigate a
hard problem like a team before it touches the code: many independent investigations,
cross-examination, finalists, a human decision, then a verified implementation.

Works on any agent platform - OpenCode, Claude, Gemini, ChatGPT, Grok - and degrades
gracefully from real parallel subagents down to a single web chat.

## Why

A single agent converges too early. It finds one plausible cause and starts editing.
Arena deliberately produces *disagreement first*:

- **Different lenses** - each investigator is forced to ask a different question
  (root-cause, concurrency, security, regression risk, devil's advocate, ...).
- **Evidence over confidence** - every claim needs a quote or is labeled an assumption.
- **Falsification** - each solution must state a prediction, and predictions get
  checked. Solutions that fail are eliminated no matter how popular they are.
- **A human gate** - nothing is implemented until you choose.

## Quick start

1. Pick your platform adapter from `adapters/`.
2. Paste the snippet into the platform's instruction file (`AGENTS.md`,
   `CLAUDE.md`, `GEMINI.md`, custom instructions, ...).
3. Send a message containing `-=-=-=` to turn Arena on.

That is it. No dependencies, no code.

```
-=-=-=   turn Arena on
-+       turn Arena off (the only way)
/*       authorize implementation
q12      use 12 investigators
123123123  Death Battle between the finalists
qweqweqwe  End Round re-check
```

Every command can be renamed in the config - including the activation token and the
Death Battle / End Round names. See `docs/custom-commands.md`. `-+` always works as the
emergency exit.

## How it works

```
Phase 0  Frame the problem
Phase 1  N independent investigations (one lens each) -> dossiers
Phase 2  Cross-examination: cluster by root cause, check predictions, attack
Phase 3  Finalists (1-2 genuinely distinct solutions)
Phase 4  WAITING FOR USER DECISION
Phase 5  Death Battle   (optional)
Phase 6  End Round     (optional)
Phase 7  Implement     (only after /*)
Phase 8  Arena Report
```

The full rules are in `core/arena.md`. A one-page version is `core/arena-lite.md`.

## Repo map

```
core/arena.md              canonical protocol (v3)
core/arena-lite.md         one-page version
docs/capability-tiers.md   how it adapts to agents vs sequential tools vs web chat
docs/lenses-and-rubrics.md the lens deck, finalist rubric, Death Battle rubric
docs/custom-commands.md   renaming commands and mode labels
docs/usage.md             step-by-step guide for new users
adapters/                  per-platform install snippets
benchmarks/                how to measure whether Arena actually helps
legacy/                    the original OpenCode-only v2 protocol
```

## Design principles

Evidence over confidence. Root cause over symptoms. Minimal safe change over
unnecessary rewrite. Reversible where practical. Explicit uncertainty over pretended
certainty. Agreement is evidence, not proof.

## License

MIT - see `LICENSE`. The protocol text is meant to be copied into your own prompts.
