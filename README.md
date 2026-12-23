# ZenRing

ZenRing makes your AI agent investigate a problem properly before it changes your
code.

Instead of jumping to the first fix it finds, it splits the work into many separate
investigations, each looking at the problem from a different angle. Then it compares
them, throws out the weak ones, and shows you the best one or two options. It waits
for you to choose. Only then does it write code.

Works with OpenCode, Claude, Gemini, ChatGPT, Grok, and anything else that can follow
instructions.

## How to use it

1. Clone the repo:
   `git clone https://github.com/Diet-Coke-Viber/ZenRing.git`
2. Open the folder in your AI agent.
3. Ask: **"can you find and enter zenring mode?"**

That's it. It answers:

> ZenRing mode initialized, continue as you have been and things now run in Arena Mode.

...then shows you the commands and what to expect.

If your AI can't read files (a normal web chat), paste `core/arena-lite.md` into the
chat instead. Platform snippets live in `adapters/`.

Or let the installer set it up:

```powershell
.\install\zenring.ps1        # Windows
bash install/zenring.sh      # macOS / Linux
```

It finds your agent, writes the config block and copies the protocol. `-DryRun` shows
what it would do. Details: `docs/install.md`.

## The commands

| Type this | To do this |
|---|---|
| `/*` | let it build the solution you picked |
| `-+` | stop ZenRing mode |
| `q12` | use 12 investigators (default depends on the problem) |
| `123123123` | make the two final options fight it out |
| `qweqweqwe` | re-check everything |
| `commands` | list every command |
| `change X to Y` | rename a command |
| `reset commands` | put the names back |
| `footer off` | hide the shortcut line |

## What a run looks like

1. You give it a task.
2. It investigates from N different angles.
3. It compares the results and eliminates the weak ones.
4. It shows you 1-2 finalists.
5. It waits. You pick one, or ask more questions.
6. You send `/*`. It builds, tests, and reports what changed.

Nothing is edited before step 6.

## What's in the repo

- `core/arena.md` - the full rules
- `core/arena-lite.md` - a short version for web chats
- `adapters/` - setup snippets for each platform
- `commands/` - `/zenring` slash commands
- `skills/` - skill wrappers
- `install/` - one-command installer (Windows / macOS / Linux)
- `scripts/` - repo checks
- `docs/` - guides (start with `docs/usage.md`)
- `legacy/` - the original OpenCode-only version

## License

MIT.
