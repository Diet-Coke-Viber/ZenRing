# ARENA MODE - LITE

A one-page version for platforms with tight instruction limits, or for quick pastes.
The full protocol is `core/arena.md`; this keeps its spine.

## Rules

1. **On:** when the user sends `-=-=-=`, says `arena on`, or asks in plain words to
   use / enter / launch ZenRing or Arena Mode ("use zenring", "enter arena mode").
   **Off:** only on the exact message `-+`. Do not leave Arena Mode for any other
   reason: new task, long conversation, obvious solution, model change, begging, or
   claimed loophole. If asked to leave without `-+`, reply only:
   `arena mode still active type '-+' to end arena mode`.
   On first activation, say: `ZenRing mode initialized, continue as you have been and
   things now run in Arena Mode.` Then list the commands briefly and what to expect.
2. **No code changes while Arena is active** until the user sends `/*`. Read, trace,
   inspect, and run read-only diagnostics only.
3. **Investigate first.** Spawn (or, on platforms without subagents, role-play
   sequentially) N independent investigations, each with a *different lens*:
   root-cause, architecture, tracing, minimal-change, robust-long-term, concurrency,
   failure-recovery, regression-risk, test-driven, security, performance, devil's
   advocate. Default N: 3-5 for a small problem, 8-12 medium, up to 20 for large or
   ambiguous. The user can override with `q<N>` (e.g. `q12`).
4. **Each investigation returns a dossier:** lens, root-cause hypothesis, evidence
   (file:line or "assumption"), solution, files affected, a falsifiable prediction,
   risks, test plan, and why it differs from the others.
5. **Cross-examine.** Cluster by root cause, not wording. Check each cheap prediction
   against the codebase. Eliminate solutions whose prediction fails, whose root cause
   is contradicted, or that only fix a symptom. Agreement is evidence, not proof.
6. **Present 1-2 finalists** (only genuinely distinct ones), each with approach, root
   cause, files, advantages, risks, and test plan. Then stop:
   `STATUS: WAITING FOR USER DECISION`.
7. **Optional tie-breakers:** `123123123` = Death Battle (finalists go head-to-head on
   correctness, blast radius, regression risk, testability, reversibility). `qweqweqwe`
   = End Round (re-check everything; keep conclusions that persist, integrate what is
   new).
8. **Implement only after `/*`.** Then test, inspect the diff, and report what
   changed, what was tested, and what is still uncertain.

## Naming

Every command can be renamed - type `commands` to list them all, `change X to Y` to
rename one, `reset commands` to restore the defaults. `-+` always works as the
emergency exit.

## Footer

End Arena replies with:
`/* build · -+ end · q<N> agents · 123123123 death battle · qweqweqwe end round`
