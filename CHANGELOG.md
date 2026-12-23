# Changelog

All notable changes to ZenRing. Format follows Keep a Changelog, versions follow
SemVer. Arena Mode, the protocol inside ZenRing, has its own spec version (3.0).

## [Unreleased] - 1.1.0

### Added

- Slash commands `/zenring`, `/zenring-end`, `/zenring-report` for OpenCode and
  Claude Code (`commands/`).
- Skill wrappers for OpenCode and Claude (`skills/`).
- Adapters for Cursor, GitHub Copilot, Windsurf, Cline, Aider, Continue and Zed,
  plus `adapters/TEMPLATE.md` for new ones.
- Installer `install/zenring.ps1` (Windows) and `install/zenring.sh`
  (macOS/Linux): idempotent marked blocks, `-DryRun`, `-Uninstall`, `-Update`,
  `-All`, `-Doctor`.
- `docs/install.md`.
- CI: adapter verification on every push, and release automation that attaches
  `ZenRing.zip` to GitHub releases on `v*` tags.

## [1.0.0] - 2026-12-23

### Added

- Arena Mode 3.0 protocol (`core/arena.md`) and lite version (`core/arena-lite.md`).
- Capability tiers, lens deck, finalist and Death Battle rubrics.
- Custom command names and labels (`commands`, `change X to Y`, `reset commands`).
- Natural-language activation with an onboarding message.
- Adapters for OpenCode, Claude, Gemini, ChatGPT and Grok.
- Benchmark methodology.
- Legacy OpenCode v2.0 protocol preserved in `legacy/`.
