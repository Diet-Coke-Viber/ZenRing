# Using ZenRing

ZenRing is an instruction set, not software. There is nothing to install, compile or
run. Clone the repo, open it in an AI agent, and ask for the mode by name.

## What you need

- An AI agent that can read files in a folder (OpenCode, Claude Code, Gemini CLI, ...)
  or a web chat where you can paste text.
- Optional: git, to clone.

## Step 1 - Get the files

```
git clone https://github.com/Diet-Coke-Viber/ZenRing.git
```

or download the ZIP and unzip it.

## Step 2 - Enter ZenRing

Open the ZenRing folder in your agent and just ask:

```
can you find and enter zenring mode?
```

Any wording works: `use zenring`, `launch zenring`, `enter the arena mode`,
`start arena`. The agent finds `core/arena.md` in the repo, reads it, and activates.

You will see:

```
ZenRing mode initialized, continue as you have been and things now run in Arena Mode.

Commands
  /*             authorize implementation of the chosen solution
  -+             end Arena Mode (the only way out)
  q<N>           set the number of investigators, e.g. q12
  123123123      Death Battle between the finalists
  qweqweqwe      End Round re-check
  commands       list the commands again
  change X to Y  rename a command for this session
  reset commands restore the default names
  footer off     hide the shortcut footer
  arena report   print the Arena Report

What to expect
  1. Give me a task. I investigate it from N different angles first.
  2. I cross-examine the results and eliminate weak solutions with evidence.
  3. I present 1-2 finalists and wait for your decision.
  4. Nothing is edited until you send /*.
  5. After /* I implement, test, and report exactly what changed.
```

That is the whole setup. The old token `-=-=-=` still works as a shortcut.

## Step 3 - Give it a task

```
my login endpoint returns 500 under load, q8
```

`q8` is optional: it sets 8 investigators. Without it, ZenRing sizes the run to the
problem.

## Step 4 - Work through the Arena

It investigates from different angles, cross-examines, and stops at:

```
STATUS: WAITING FOR USER DECISION
```

At that point you can:

- pick a finalist ("go with A")
- ask questions about the evidence
- `123123123` - Death Battle if the finalists are too close
- `qweqweqwe` - End Round to re-check everything
- `q<N>` - change the investigator count for the next round
- `/*` - authorize implementation of the chosen solution

## Step 5 - Build

Send `/*`. ZenRing implements the chosen solution, tests it, inspects the diff, and
reports what changed, what was tested and what is still uncertain.

## Step 6 - End

Send exactly:

```
-+
```

That is the only thing that turns Arena Mode off.

## Step 7 - Customize (optional)

- `commands` - list every command
- `change deathbattle to duel` - rename a command for the session
- `reset commands` - restore the defaults
- `footer off` - hide the shortcut footer
- Or edit the config block in `core/arena.md` for permanent changes
  (`docs/custom-commands.md`).

## No file access? Use an adapter

Web chats cannot read the cloned repo, so paste the text instead:

| You use | Paste this |
|---|---|
| Claude web | `core/arena-lite.md` in the chat or Project instructions |
| Gemini web | `core/arena-lite.md` in a Gem |
| ChatGPT | `core/arena-lite.md`, or a Custom GPT with `core/arena.md` uploaded |
| Grok | `core/arena-lite.md` in the chat or custom instructions |

Then say `use zenring` (or send `-=-=-=`) in the chat. Platform snippets are in
`adapters/`.

## Troubleshooting

| Problem | Fix |
|---|---|
| It does not enter the mode | Make sure the agent can read the ZenRing folder, or paste the lite text. |
| Nothing happens on `-=-=-=` | The protocol is not in context. Ask "use zenring" so it looks for the file. |
| It is slow or expensive | Lower the investigator count: `q3` or `q5`. |
| It keeps asking me to decide | That is the design. Choose a finalist and send `/*`. |
| The chat has an instruction limit | Use `core/arena-lite.md`. |
| It will not stop | Only `-+` ends it. That is intentional. |
