# Adapter: OpenCode

## Install

1. Put `core/arena.md` somewhere stable, e.g.
   `~/.config/opencode/arena-mode-protocol.md`.
2. Add the snippet below to your global `AGENTS.md` (or a project `AGENTS.md`).

## AGENTS.md snippet

```markdown
## Arena Mode

Trigger: a message containing `-=-=-=`, `arena on`, or a plain request like
"use zenring", "launch zenring", "enter arena mode".

When triggered:
1. Find and read the protocol (`core/arena.md` in the ZenRing repo, or
   `~/.config/opencode/arena-mode-protocol.md`).
2. It is the head constitution for the session while Arena Mode is active.
3. Print the activation announcement and onboarding from the protocol, then continue.
4. Do not require the protocol to be re-uploaded.

Shortcuts:
- `/*` = authorize build/implementation
- `-+` = end Arena Mode (only way to exit)
- `q<N>` e.g. `q12` = investigator count override
- `123123123` = Death Battle for the finalists
- `qweqweqwe` = End Round re-check
```

## Notes for this platform

- **Tier 1.** OpenCode can spawn subagents, so investigations run as real isolated
  agents. Give each one a different lens and do not let them see each other's output.
- Keep N modest by default (auto: 3-20 depending on complexity). Every investigator is
  a real model call; `q<N>` is the budget control.
- The `footer off` command is useful in long sessions.
- The v2 OpenCode-only protocol is preserved in `legacy/arena-v2.0-opencode.txt` if you
  prefer the original wording.
