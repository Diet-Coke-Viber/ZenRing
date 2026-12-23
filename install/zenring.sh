#!/usr/bin/env bash
# ZenRing installer for macOS / Linux. Safe to re-run.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
VERSION="$(tr -d '[:space:]' < "$REPO_ROOT/VERSION")"

PLATFORM="auto"
SCOPE="project"
TARGET=""
DRYRUN=0
UNINSTALL=0
DOCTOR=0

usage() {
  cat <<'EOF'
Usage: zenring.sh [options]

Installs ZenRing Arena Mode into your AI agent's config.

Options:
  --platform <name>  opencode|claude|gemini|copilot|cursor|windsurf|cline|
                     aider|continue|zed|chatgpt|grok|all   (default: auto)
  --scope <s>        project|global                        (default: project)
  --target <dir>     project directory                     (default: current)
  --dry-run          show what would happen, change nothing
  --uninstall        remove the ZenRing block
  --doctor           report what is installed
  -h, --help         this help

Examples:
  bash install/zenring.sh
  bash install/zenring.sh --platform cursor --dry-run
  bash install/zenring.sh --platform all --scope global
  bash install/zenring.sh --uninstall
EOF
}

while [ $# -gt 0 ]; do
  case "$1" in
    --platform) PLATFORM="${2:-}"; shift 2 ;;
    --platform=*) PLATFORM="${1#*=}"; shift ;;
    --scope) SCOPE="${2:-}"; shift 2 ;;
    --scope=*) SCOPE="${1#*=}"; shift ;;
    --target) TARGET="${2:-}"; shift 2 ;;
    --target=*) TARGET="${1#*=}"; shift ;;
    --dry-run) DRYRUN=1; shift ;;
    --uninstall) UNINSTALL=1; shift ;;
    --doctor) DOCTOR=1; shift ;;
    -h|--help) usage; exit 0 ;;
    *) echo "unknown option: $1"; usage; exit 1 ;;
  esac
done

ROOT="$(pwd)"
if [ -n "$TARGET" ]; then ROOT="$(cd "$TARGET" && pwd)"; fi

PLATFORMS="opencode claude gemini copilot cursor windsurf cline aider continue zed chatgpt grok"

label() {
  case "$1" in
    opencode) echo "OpenCode" ;; claude) echo "Claude Code" ;; gemini) echo "Gemini CLI" ;;
    copilot) echo "GitHub Copilot" ;; cursor) echo "Cursor" ;; windsurf) echo "Windsurf" ;;
    cline) echo "Cline" ;; aider) echo "Aider" ;; continue) echo "Continue" ;;
    zed) echo "Zed" ;; chatgpt) echo "ChatGPT" ;; grok) echo "Grok" ;;
    *) echo "$1" ;;
  esac
}

project_file() {
  case "$1" in
    opencode) echo "AGENTS.md" ;; claude) echo "CLAUDE.md" ;; gemini) echo "GEMINI.md" ;;
    copilot) echo ".github/copilot-instructions.md" ;; cursor) echo ".cursor/rules/zenring.mdc" ;;
    windsurf) echo ".windsurf/rules/zenring.md" ;; cline) echo ".clinerules/zenring.md" ;;
    aider) echo "CONVENTIONS.md" ;; continue) echo ".continue/rules/zenring.md" ;;
    zed) echo ".rules" ;; *) echo "" ;;
  esac
}

global_file() {
  case "$1" in
    opencode) echo "$HOME/.config/opencode/AGENTS.md" ;;
    claude) echo "$HOME/.claude/CLAUDE.md" ;;
    gemini) echo "$HOME/.gemini/GEMINI.md" ;;
    cursor) echo "$HOME/.cursor/rules/zenring.mdc" ;;
    *) echo "" ;;
  esac
}

global_dir() {
  case "$1" in
    opencode) echo "$HOME/.config/opencode" ;;
    claude) echo "$HOME/.claude" ;;
    gemini) echo "$HOME/.gemini" ;;
    cursor) echo "$HOME/.cursor/rules" ;;
    *) echo "" ;;
  esac
}

header() {
  case "$1" in
    cursor) printf -- '---\ndescription: ZenRing Arena Mode\nglobs:\nalwaysApply: true\n---\n' ;;
    windsurf) printf -- '---\ntrigger: model_decision\ndescription: ZenRing Arena Mode\n---\n' ;;
    continue) printf -- '---\ndescription: ZenRing Arena Mode\nalwaysApply: true\n---\n' ;;
    *) printf '' ;;
  esac
}

protocol_block() {
  local proto="$1"
  sed -e "s|@VERSION@|$VERSION|g" -e "s|@PROTO@|$proto|g" <<'EOF'
<!-- zenring:start v@VERSION@ -->
## ZenRing / Arena Mode

Trigger: the user asks to enter, use or launch ZenRing or Arena Mode ("use zenring", "enter arena mode"). The token `-=-=-=` also works.

Read the protocol at `@PROTO@` and follow it as the head constitution while Arena Mode is active. Print its activation announcement once, then continue with the task.

End only with `-+`.

Shortcuts: `/*` build | `-+` end | `q<N>` agents | `123123123` death battle | `qweqweqwe` end round | `commands` list
<!-- zenring:end -->
EOF
}

strip_block() {
  awk '
    /<!-- zenring:start/ { inblock = 1 }
    inblock && /<!-- zenring:end -->/ { inblock = 0; next }
    !inblock { print }
  ' "$1"
}

trim_trailing() {
  awk '{ lines[NR] = $0 } END { n = NR; while (n > 0 && lines[n] ~ /^[[:space:]]*$/) n--; for (i = 1; i <= n; i++) print lines[i] }'
}

install_block() {
  local file="$1" hdr="$2" proto="$3"
  local dir action="installed"
  dir="$(dirname "$file")"
  if [ "$DRYRUN" -eq 1 ]; then echo "  [dry-run] would install: $file"; return 0; fi
  if [ -f "$file" ] && grep -q '<!-- zenring:start' "$file"; then action="updated"; fi
  mkdir -p "$dir"
  local tmp; tmp="$(mktemp)"
  if [ -f "$file" ]; then
    strip_block "$file" | trim_trailing > "$tmp"
    if [ -s "$tmp" ]; then printf '\n' >> "$tmp"; fi
  fi
  if [ ! -s "$tmp" ] && [ -n "$hdr" ]; then printf '%s\n' "$hdr" > "$tmp"; fi
  protocol_block "$proto" >> "$tmp"
  mv "$tmp" "$file"
  echo "  $action: $file"
}

has_real_content() {
  awk '
    NR == 1 && $0 == "---" { fm = 1; next }
    fm == 1 { if ($0 == "---") { fm = 0 }; next }
    /[^[:space:]]/ { found = 1 }
    END { exit(found ? 0 : 1) }
  ' "$1"
}

remove_block() {
  local file="$1"
  if [ ! -f "$file" ] || ! grep -q '<!-- zenring:start' "$file"; then
    echo "  skip (nothing to remove): $file"; return 0
  fi
  if [ "$DRYRUN" -eq 1 ]; then echo "  [dry-run] would remove block: $file"; return 0; fi
  local tmp; tmp="$(mktemp)"
  strip_block "$file" | trim_trailing > "$tmp"
  if [ -s "$tmp" ] && has_real_content "$tmp"; then
    mv "$tmp" "$file"; echo "  removed block: $file"
  else
    rm -f "$tmp" "$file"; echo "  removed file: $file"
  fi
}

install_protocol() {
  local dir="$1" name="$2"
  if [ "$DRYRUN" -eq 1 ]; then echo "  [dry-run] would copy protocol to $dir/$name"; return 0; fi
  mkdir -p "$dir"
  cp "$REPO_ROOT/core/arena.md" "$dir/$name"
  cp "$REPO_ROOT/core/arena-lite.md" "$dir/arena-lite.md"
}

detect() {
  local out=""
  if [ -e AGENTS.md ] || [ -d .opencode ]; then out="$out opencode"; fi
  if [ -e CLAUDE.md ] || [ -d .claude ]; then out="$out claude"; fi
  if [ -e GEMINI.md ] || [ -d .gemini ]; then out="$out gemini"; fi
  if [ -d .github ]; then out="$out copilot"; fi
  if [ -d .cursor ]; then out="$out cursor"; fi
  if [ -d .windsurf ]; then out="$out windsurf"; fi
  if [ -d .clinerules ]; then out="$out cline"; fi
  if [ -e CONVENTIONS.md ]; then out="$out aider"; fi
  if [ -d .continue ]; then out="$out continue"; fi
  if [ -e .rules ]; then out="$out zed"; fi
  echo "$out"
}

echo "ZenRing $VERSION  ($SCOPE scope, $ROOT)"

SELECTED=""
if [ "$PLATFORM" = "all" ]; then
  for p in $PLATFORMS; do
    if [ -n "$(project_file "$p")" ]; then SELECTED="$SELECTED $p"; fi
  done
elif [ "$PLATFORM" != "auto" ]; then
  SELECTED="$PLATFORM"
else
  SELECTED="$(detect)"
  if [ -z "$SELECTED" ]; then
    echo ""
    echo "No AI agent config detected. Pick a platform:"
    i=0; names=""
    for p in $PLATFORMS; do
      if [ -n "$(project_file "$p")" ]; then
        i=$((i + 1)); names="$names $p"
        echo "  [$i] $p"
      fi
    done
    printf 'Number (or Enter to cancel): '
    read -r answer || true
    case "$answer" in
      ''|*[!0-9]*) echo "Nothing to do."; exit 0 ;;
    esac
    if [ "$answer" -ge 1 ] && [ "$answer" -le "$i" ]; then
      SELECTED="$(echo $names | cut -d' ' -f"$answer")"
    else
      echo "Nothing to do."; exit 0
    fi
  fi
fi

for p in $SELECTED; do
  echo ""
  echo "[$(label "$p")]"
  pf="$(project_file "$p")"
  if [ -z "$pf" ]; then
    echo "  No config file on this platform. Paste core/arena-lite.md into the chat, then say 'use zenring'."
    continue
  fi

  eff_scope="$SCOPE"
  gf="$(global_file "$p")"
  if [ "$eff_scope" = "global" ] && [ -z "$gf" ]; then
    echo "  No known global config for $(label "$p"); using project scope."
    eff_scope="project"
  fi

  if [ "$eff_scope" = "global" ]; then
    file="$gf"
    pdir="$(global_dir "$p")"
    pname="arena-mode-protocol.md"
    pref="$pdir/$pname"
  else
    file="$ROOT/$pf"
    pdir="$ROOT/.zenring"
    pname="arena.md"
    pref=".zenring/arena.md"
  fi

  if [ "$DOCTOR" -eq 1 ]; then
    if [ -f "$file" ]; then
      if grep -q '<!-- zenring:start' "$file"; then
        v="$(grep -o '<!-- zenring:start v[^ ]*' "$file" | head -n 1 | sed 's/.* v//')"
        echo "  OK: block v$v in $file"
      else
        echo "  MISSING: no ZenRing block in $file"
      fi
    else
      echo "  not installed: $file"
    fi
    continue
  fi

  if [ "$UNINSTALL" -eq 1 ]; then
    remove_block "$file"
    continue
  fi

  install_protocol "$pdir" "$pname"
  install_block "$file" "$(header "$p")" "$pref"
done

if [ "$DRYRUN" -eq 1 ] && [ "$UNINSTALL" -eq 0 ] && [ "$DOCTOR" -eq 0 ]; then
  echo ""
  echo "Block that would be written (project scope example):"
  protocol_block '.zenring/arena.md'
fi
if [ "$UNINSTALL" -eq 1 ]; then
  echo ""
  echo "Note: copied protocol files (.zenring/ or the global config dir) were left in place."
fi
