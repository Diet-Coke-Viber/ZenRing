# Contribution guide

Arena is a text protocol. Contributions are judged on clarity and on whether they
actually improve investigation quality, not on length.

## Ground rules

- Keep `core/arena.md` platform-neutral. Platform specifics go in `adapters/`.
- Every rule should be checkable: a reader should be able to tell whether it was
  followed.
- Prefer removing a rule over adding one if the behavior survives.
- Never weaken the falsification gate or the persistence rule without a strong reason
  stated in the PR.
- If you change behavior, update `core/arena-lite.md` and the docs too.
- If you add a claim ("Arena finds more bugs"), add or link a benchmark that supports it.

## Versioning

- `3.x.y` - clarifications and adapters (patch), new optional modes or docs (minor),
  breaking changes to commands or phases (major).
- The legacy OpenCode v2 protocol stays in `legacy/` untouched.
