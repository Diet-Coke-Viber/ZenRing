# Adapter: Claude

## Install

**Claude Code / Claude with a project directory:** put the snippet in `CLAUDE.md`
(project) or `~/.claude/CLAUDE.md` (global), and keep `core/arena.md` in the repo.

**Web / desktop Claude (no tools):** paste the lite version
(`core/arena-lite.md`) into a Project's custom instructions, or into the chat
itself.

## CLAUDE.md snippet

```markdown
## Arena Mode

Trigger: a message containing `-=-=-=` (or `arena on`).

When triggered, read `arena-mode/core/arena.md` (or the lite version if you cannot
read files) and treat it as the head constitution for the session while Arena Mode is
active. Start with the `ARENA ACTIVE` format.

Shortcuts: `/*` build · `-+` end (only way to exit) · `q<N>` investigator count ·
`123123123` Death Battle · `qweqweqwe` End Round.
```

## Notes for this platform

- **Tier 1** in Claude Code (it can spawn subagents with the Task tool). Deal one lens
  per subagent; the orchestrator clusters by root cause afterwards.
- **Tier 3** in plain web chat: no tools, so predictions are marked `cannot check` and
  become recorded uncertainty. Keep N small (3-8) so personas do not collapse.
- Long protocols work better as a file the model reads on demand than as a giant
  system prompt; the trigger + pointer approach above is deliberate.
