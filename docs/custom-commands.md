# Custom Commands

Arena's vocabulary is a default, not a law. Any team can rename the commands and the
mode labels to whatever they already say in their own workflow.

## The slots

Every command is a slot. You add aliases per slot in the config block of
`core/arena.md` §4:

| Slot | Default | What it does |
|------|---------|--------------|
| `on` | `-=-=-=`, `arena on` | activate Arena |
| `off` | `-+` | deactivate Arena |
| `build` | `/*` | authorize implementation |
| `agents` | `q<N>` | set the investigator count |
| `deathbattle` | `123123123` | Death Battle between finalists |
| `endround` | `qweqweqwe` | End Round re-check |
| `report` | `arena report` | print or save the Arena Report |
| `footer` | `footer on`, `footer off` | toggle the shortcut footer |

## Examples

The defaults are what everyone gets for free: `123123123` = Death Battle,
`qweqweqwe` = End Round, `q<N>` = agents, `/*` = build, `-+` = end. The config only
matters if someone wants different words.

### Replace just one command

```yaml
replace:
  deathbattle: ["duel"]
```

Death Battle now answers to `duel` instead of `123123123`; every other default is
untouched.

### Minimal: rename the two battle modes

```yaml
commands:
  deathbattle: ["duel"]
  endround: ["recheck"]
labels:
  deathbattle: "Duel"
  endround: "Recheck"
```

Now `duel` runs the Death Battle and the output says `DUEL` instead of
`DEATH BATTLE`. `123123123` still works because `canonical: on` by default.

### Full rename: only your vocabulary works

```yaml
canonical: off
commands:
  on: ["zenring on"]
  off: ["zenring off"]
  build: ["ship it"]
  agents: ["agents <N>"]
  deathbattle: ["duel"]
  endround: ["recheck"]
  report: ["report"]
  footer: ["footer off", "footer on"]
```

With `canonical: off`, `-=-=-=` and `/*` no longer trigger anything. `-+` still ends
Arena as an emergency exit - that one is deliberately not removable.

### Non-English vocabulary

```yaml
commands:
  on: ["शुरू करो"]
  off: ["बंद करो"]
  build: ["बनाओ"]
  agents: ["सदस्य <N>"]
  deathbattle: ["द्वंद्व"]
  endround: ["पुनः जाँच"]
```

## Matching rules

- Case-insensitive, trimmed.
- Multi-word aliases are fine: `zenring on`, `end the arena`.
- `commands:` adds aliases; `replace:` swaps a command; `canonical: off` swaps all of
  them at once.
- The longest match wins. Several commands can appear in one message.
- `<N>` is an integer placeholder, so `agents 12`, `q12`, and `#12` can coexist.
- An alias may belong to only one slot. A collision makes the config invalid and the
  defaults are used instead - better a working default than a broken override.
- Aliases are matched before free text is interpreted, so a phrase like `duel` is a
  command, not a topic.

## Labels

`labels:` only changes what is displayed (`DUEL`, `RECHECK`), never what is accepted.
That way the trigger vocabulary and the report vocabulary can differ.

## Where to put the config

Same place as the protocol: the config block at the top of `core/arena.md`, or your
platform adapter's instruction file. On platforms with no config file, paste the
config lines right after the protocol text.
