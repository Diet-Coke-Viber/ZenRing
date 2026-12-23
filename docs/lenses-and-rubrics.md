# Lenses and Rubrics

The lens deck is what makes "N independent investigations" actually independent. Each
investigator gets a different lens, and the lens forces a different question.

## The default lens deck

Deal these round-robin in order, skipping any lens that does not apply to the task.

| # | Lens | The question it forces |
|---|------|------------------------|
| 1 | root-cause | What is the earliest point where behavior diverges from expectation? |
| 2 | architecture | Is the problem in the design, not the code? What boundary is wrong? |
| 3 | code-tracing | Follow the exact call path end to end and find where it breaks. |
| 4 | minimal-change | What is the smallest edit that removes the failure? |
| 5 | robust-long-term | What change makes this class of failure impossible later? |
| 6 | platform-behavior | Is this OS, runtime, browser, or version specific? |
| 7 | concurrency/lifecycle | Races, ordering, cancellation, timeouts, resource lifetime? |
| 8 | failure-recovery | What happens when it fails midway? Is state consistent after? |
| 9 | regression-risk | What unrelated behavior could this touch? What tests exist? |
| 10 | alternative-implementation | Could a different mechanism solve it entirely? |
| 11 | test-driven | Write the failing test first; what would it assert? |
| 12 | backwards-compatibility | What contracts, formats, or APIs must not change? |
| 13 | security | Untrusted input, permissions, injection, secrets, exposure? |
| 14 | performance | Complexity, allocations, I/O, caching, scaling? |
| 15 | data-flow | Where does the bad value originate and where does it propagate? |
| 16 | user-experience | What does the end user actually experience when this fails? |
| 17 | maintainer-cost | Which fix will someone still understand in two years? |
| 18 | observability | Could logs/metrics have answered this instantly? What is missing? |
| 19 | devil's advocate | Assume the obvious fix is wrong. Why? |
| 20 | simplest-possible | What if the real cause is boring: a typo, a stale cache, a config? |

If N is larger than the deck, deal a second pass with the qualifier
"second opinion on <lens>" and require the investigator to start from the first pass's
conclusions and go deeper, not repeat them.

## Finalist rubric

Used to present and compare finalists (never to fabricate a winner).

| Criterion | What it asks |
|-----------|--------------|
| Correctness | Does it actually fix the root cause? |
| Root-cause accuracy | Is the diagnosis right, or is the fix a coincidence? |
| Blast radius | How much code/behavior must change? |
| Regression risk | What else could break, and how likely? |
| Testability | Can we prove it works? |
| Reversibility | How easily can it be undone? |
| Maintenance cost | Who will understand it later? |

No numeric scores are required. If numbers are used, they must be justified per
criterion, and a single high total must never override a failed correctness check.

## Death Battle rubric

`123123123` runs the finalists head-to-head. Each side must:

1. Re-state its strongest case in one paragraph.
2. Attack the other side's weakest assumption with concrete evidence.
3. Surface at least one hidden edge case or stability risk.
4. Estimate long-term maintenance cost.
5. Make one new prediction and check it (or mark it uncheckable).

Weights (default, adapter-configurable):

- correctness 30
- root-cause accuracy 20
- regression risk 20
- blast radius 10
- testability 10
- reversibility / maintenance 10

The winner must be explainable by *which criteria* it won, not by vibes. If the battle
produces a hybrid, name the parent and exactly what changed.

## End Round

`qweqweqwe` re-runs the review. Requirements:

- Same investigators (or representatives) re-present, not new invented ones.
- Keep what persists and say why persistence raises confidence.
- Integrate anything genuinely new.
- Output revised finalists with a diff-style note: `unchanged: ...`, `changed: ...`.
