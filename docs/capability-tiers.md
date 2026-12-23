# Capability Tiers

Arena must work on a powerful coding agent and on a plain web chat. The tier describes
what the platform can do; the protocol requirements stay the same.

A platform has one tier per capability, not one tier overall. Use the highest tier the
task actually needs.

| Tier | Name | Typical platforms | Investigations run as |
|------|------|-------------------|------------------------|
| 1 | Native agents | OpenCode, Claude Code (Task tool), agent frameworks with subagent APIs | Real parallel subagents, isolated context |
| 2 | Sequential tools | ChatGPT/Claude/Gemini with file or code tools but no subagents | One investigation per turn/step, sealed before the next |
| 3 | Single context | Web chat with no tools | Role-played perspectives, sealed dossiers, strict persona separation |

## Detecting the tier

1. Is there a tool that spawns a subagent? -> Tier 1.
2. Can the model read files or run commands? -> Tier 2.
3. Otherwise -> Tier 3.

Adapters can pin the tier (`tier: 2`) when detection is unreliable.

## Tier 1 - Native agents

- Spawn N investigators with the same problem statement and project context.
- Give each one a different lens card.
- Investigators must not see each other's outputs while working.
- Collect all dossiers, then run cross-examination in the orchestrator.
- Additional targeted investigators can be spawned mid-arena (expansion).
- Cost note: N agents multiply context and time. Start with the N suggested in
  `core/arena.md` §10 unless the user overrides with `q<N>`.

## Tier 2 - Sequential tools

- Run investigators one at a time, in order.
- **Seal each dossier before starting the next.** Do not revise an earlier dossier to
  agree with a later one.
- The model may reuse file evidence across investigations, but must not reuse another
  investigator's reasoning or conclusions.
- Announce the lens at the start of each dossier.
- Cross-examination happens after all dossiers are complete.

## Tier 3 - Single context

- The model plays each investigator as a distinct persona, one at a time.
- **Seal rule:** finish a dossier, label it `DOSSIER n SEALED`, then switch persona.
  Never let a later persona "remember" an earlier persona's opinion as its own.
- Dossiers must be written out in full so the user can audit them.
- Predictions that require reading code are marked `cannot check (no tools)` and become
  recorded uncertainty rather than eliminations.
- Keep N modest (3-8) to avoid the personas collapsing into one voice.

## What each tier can and cannot guarantee

| Guarantee | Tier 1 | Tier 2 | Tier 3 |
|-----------|--------|--------|--------|
| Context isolation between investigators | Yes | Partial (sealed turns) | No (discipline only) |
| Real parallel work | Yes | No | No |
| Prediction checking against code | Yes | Yes | No |
| Code implementation after `/*` | Yes | Yes | Usually no |

The protocol must never pretend a lower tier has a higher tier's guarantees. If a
prediction cannot be checked, say so; do not guess it.
