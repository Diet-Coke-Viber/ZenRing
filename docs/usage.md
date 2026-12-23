# Using ZenRing

ZenRing is an instruction set, not software. There is nothing to install, compile or
run. You give the instructions to an AI, and it changes how that AI works on hard
problems.

## What you need

- Any AI that can follow instructions: OpenCode, Claude, Gemini, ChatGPT, Grok, ...
- A text editor.
- Optional: git, to clone the repo.

## Step 1 - Get the files

```
git clone https://github.com/<you>/ZenRing.git
```

or download the ZIP and unzip it.

## Step 2 - Pick your adapter

| You use | Open this file | Your tier |
|---|---|---|
| OpenCode | `adapters/opencode/AGENTS.md` | 1 - real subagents |
| Claude Code | `adapters/claude/CLAUDE.md` | 1 - real subagents |
| Claude web | `core/arena-lite.md` | 3 - single context |
| Gemini CLI | `adapters/gemini/GEMINI.md` | 2 - sequential tools |
| Gemini web | `core/arena-lite.md` | 3 - single context |
| ChatGPT | `adapters/chatgpt/instructions.md` | 2 or 3 |
| Grok | `adapters/grok/system-prompt.md` | 3 - single context |

Tiers are explained in `docs/capability-tiers.md`.

## Step 3 - Install the snippet

The adapter file tells you exactly where its snippet goes. In general:

- **Agents with a project instructions file** (OpenCode, Claude Code, Gemini CLI):
  paste the snippet into `AGENTS.md` / `CLAUDE.md` / `GEMINI.md`, in the project or
  globally. Keep `core/arena.md` somewhere the agent can read and point the snippet
  at it.
- **Web chats** (Claude, Gemini, ChatGPT, Grok): paste `core/arena-lite.md` into the
  chat, a Project/Gem/GPT instruction box, or your custom instructions.

Example for OpenCode:

```markdown
## Arena Mode
Trigger: a message containing `-=-=-=`.
When triggered, read `~/.config/opencode/arena-mode-protocol.md` and follow it.
Shortcuts: /* build · -+ end · q<N> agents · 123123123 death battle · qweqweqwe end round
```

## Step 4 - Activate

Send a message containing the activation token, ideally with a task:

```
-=-=-= my login endpoint returns 500 under load, q8
```

`q8` is optional: it sets 8 investigators for this task. Without it, ZenRing picks a
sensible number for the problem's size.

## Step 5 - Work through the Arena

You will see:

```
ARENA ACTIVE
Problem: ...
Subagents: 8
Tier: 1
Phase 1 - N Independent Investigations
Phase 2 - Cross-Examination
Phase 3 - Final Two
STATUS: WAITING FOR USER DECISION
```

At the decision point you can:

- pick a finalist ("go with A")
- ask questions about the evidence
- `123123123` - Death Battle if the finalists are too close
- `qweqweqwe` - End Round to re-check everything
- `q<N>` - change the investigator count for the next round
- `/*` - authorize implementation of the chosen solution

## Step 6 - Build

Send `/*`. ZenRing implements the chosen solution, tests it, inspects the diff, and
reports what changed, what was tested and what is still uncertain.

## Step 7 - End

Send exactly:

```
-+
```

That is the only thing that turns Arena Mode off.

## Step 8 - Customize (optional)

- `commands` - list every command
- `change deathbattle to duel` - rename a command for the session
- `reset commands` - restore the defaults
- `footer off` - hide the shortcut footer
- Or edit the config block in `core/arena.md` for permanent changes
  (`docs/custom-commands.md`).

## Troubleshooting

| Problem | Fix |
|---|---|
| Nothing happens on `-=-=-=` | The instructions are not installed where the AI reads them. Check Step 3. |
| It is slow or expensive | Lower the investigator count: `q3` or `q5`. |
| It keeps asking me to decide | That is the design. Choose a finalist and send `/*`. |
| The chat has an instruction limit | Use `core/arena-lite.md` instead of the full spec. |
| It will not stop | Only `-+` ends it. That is intentional. |
