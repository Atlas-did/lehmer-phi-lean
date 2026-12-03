# Lehmer / phi(N) research — Lean sources, notes, results

Archive of small-prime-factor exclusions and necessary conditions for solutions
of `k * phi(n) = n - 1`. The full conjecture remains open. Every theorem below was compiled
with Lean 4 and audited; axiom reports are limited to
`propext`, `Classical.choice`, `Quot.sound`.

## Key results

- **omega >= 8** (`lean/OmegaEight.lean`): if `k * n.totient = n - 1` with
  `0 < n`, `2 <= k`, then `n` has at least 8 distinct prime factors.
  (omega >= 7 was the Lehmer 1932 bound, formalized in `OmegaSeven.lean`.)
- **A037225 constraints** (`lean/A037225Constraints.lean`): restrictions on
  counterexamples, including the 2-adic constraint.
- **Eight-factor consequences** ([A037225OmegaEight.lean](lean/A037225OmegaEight.lean)):
  composite divisibility counterexamples have at least eight distinct prime factors;
  positive quotient-two solutions satisfy `512 | n - 1`.
- **OEIS A158110** (`lean/OEIS158110.lean` + audit): coefficients
  `a_0 .. a_13` of `exp(sum 2^{n^3} x^n / n)`, with `a_13` a 661-digit integer.
- Supporting material: KPhi family, obstructions, extension examples,
  literature audits, review notes.

## Layout

```
lean/      Lake project sources (Lean 4.36.0, Mathlib v4.36.0) and audits
notes/     research log, summaries, platform scouting, scripts
results/   verification logs, verdict JSONs, standalone Lean exports
```

## Pull requests

- `lean-lehmer-notes` PR #1 (small-omega) and #2 (omega >= 7): merged.
- PR #3 (A037225 constraints) and #4 (omega >= 8): open, pending merge.

## Status

Written up for release; pending submission decisions. The repository is a
snapshot of the working tree at 2026-12-03.
