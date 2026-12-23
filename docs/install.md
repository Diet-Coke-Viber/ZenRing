# Install

You can paste an adapter snippet by hand, or let the installer do it. The installer
writes a marked block into your agent's instruction file and copies the protocol next
to it. It is safe to re-run: the block is replaced, never duplicated.

## Quick install

**Windows:**

```powershell
.\install\zenring.ps1
```

**macOS / Linux:**

```bash
bash install/zenring.sh
```

With no arguments it detects your platform from the current folder (`.opencode/`,
`.claude/`, `.cursor/`, ...) and asks if it finds nothing.

## Options

Both scripts take the same options (PowerShell / bash spelling):

| Option | Values | Meaning |
|---|---|---|
| `-Platform` / `--platform` | `auto`, `opencode`, `claude`, `gemini`, `copilot`, `cursor`, `windsurf`, `cline`, `aider`, `continue`, `zed`, `chatgpt`, `grok`, `all` | Which agent to configure. Default `auto`. |
| `-Scope` / `--scope` | `project`, `global` | Project file or user-wide config. Default `project`. |
| `-Target` / `--target` | directory | Project to install into. Default: current directory. |
| `-DryRun` / `--dry-run` | | Show what would happen, change nothing. |
| `-Uninstall` / `--uninstall` | | Remove the ZenRing block. |
| `-Doctor` / `--doctor` | | Report what is installed and which version. |

Examples:

```powershell
.\install\zenring.ps1 -Platform cursor -DryRun
.\install\zenring.ps1 -Platform all
.\install\zenring.ps1 -Scope global
.\install\zenring.ps1 -Uninstall
.\install\zenring.ps1 -Doctor
```

## Where it writes

Project scope (default):

| Platform | File |
|---|---|
| OpenCode | `AGENTS.md` |
| Claude Code | `CLAUDE.md` |
| Gemini CLI | `GEMINI.md` |
| GitHub Copilot | `.github/copilot-instructions.md` |
| Cursor | `.cursor/rules/zenring.mdc` |
| Windsurf | `.windsurf/rules/zenring.md` |
| Cline | `.clinerules/zenring.md` |
| Aider | `CONVENTIONS.md` |
| Continue | `.continue/rules/zenring.md` |
| Zed | `.rules` |

It also copies `core/arena.md` and `core/arena-lite.md` into `.zenring/`. Add
`.zenring/` to your project's `.gitignore` if you don't want to commit the protocol
copy.

Global scope: `~/.config/opencode/`, `~/.claude/`, `~/.gemini/`, `~/.cursor/rules/`
(depending on platform), with the protocol saved as `arena-mode-protocol.md`.

ChatGPT and Grok have no config file: paste `core/arena-lite.md` into the chat.

## What gets written

```
<!-- zenring:start v1.1.0-dev -->
## ZenRing / Arena Mode
...
<!-- zenring:end -->
```

Everything between the markers is managed by the installer. Anything outside them is
left untouched.

## Manual install

If you prefer, copy the matching file from `adapters/` by hand (each one says where it
goes), then keep `core/arena.md` somewhere the agent can read.

## Uninstall

```powershell
.\install\zenring.ps1 -Uninstall
```

Only the marked block is removed. The copied protocol files are left in place on
purpose - delete `.zenring/` yourself if you want them gone.

## Troubleshooting

| Problem | Fix |
|---|---|
| "No AI agent config detected" | Run with `-Platform <name>`, or pick from the menu. |
| The agent ignores the block | Check it is in the file your agent actually reads (see table above). |
| Old version still listed in `-Doctor` | Re-run the installer without `-Uninstall`: it updates the block. |
| Nothing works in a web chat | There is no file to edit: paste `core/arena-lite.md` instead. |
