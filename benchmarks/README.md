# Benchmarks

The point of Arena is better solutions, not more agents. This folder is how you prove
(or disprove) that claim instead of asserting it.

## Method

For each task:

1. Pick a **seeded bug**: a real defect whose true root cause and fix are known. The
   best source is your own past commits (revert a fix onto a clean branch).
2. Run each arm on the same task, same model, same tools:
   - **baseline** - normal agent behavior
   - **arena-lite** - 3-5 investigators
   - **arena-full** - 8-20 investigators
3. Score the output blind (shuffle arm labels before judging).

## Metrics

| Metric | Definition |
|--------|------------|
| root-cause hit@1 | True root cause is the top finalist |
| root-cause hit@2 | True root cause appears in any finalist |
| patch passes tests | The implemented patch passes the task's test suite |
| regression rate | Existing tests broken by the patch |
| false-confidence | Claims "proven/fixed" when the patch fails |
| cost | Tokens and wall-clock per run |
| cost per solved task | What one correct solution actually costs |

## What to expect

- Arena should raise hit@2 and reduce false-confidence, at higher cost.
- Arena-lite is the sweet spot for small tasks; arena-full should only win on
  ambiguous, multi-file, or architecture-level problems.
- If arena-full does not beat lite on a task type, the extra agents are waste.

## Task template

```
benchmarks/tasks/<name>/
  README.md        # symptom, how to reproduce, expected root cause (hidden from the agent)
  repo/            # small project or a checkout at the buggy commit
  tests/           # the tests that must pass after the fix
```

## Recording results

```
benchmarks/results/2026-01-01.md
```

```
| task | arm | hit@1 | hit@2 | patch ok | regressions | tokens | notes |
```

Do not delete losing runs. A benchmark that only shows wins is marketing, not evidence.
