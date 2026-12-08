# Lehmer / phi(N) research — Lean sources, notes, results

Archive of small-prime-factor exclusions and necessary conditions for solutions
of `k * phi(n) = n - 1`. The full conjecture remains open. Every theorem below was compiled
with Lean 4 and audited; axiom reports are limited to
`propext`, `Classical.choice`, `Quot.sound`.

## Public work overview

The current research sources, verification records and earlier experiment files
are public. [Archive manifest and scope](archive/README.md) maps the remaining
research notes, historical release package, arithmetic witnesses and Lean probes.
Experiments are preserved as process records and are distinct from verified results.

- [55 locally verified platform step proofs](https://github.com/Atlas-did/open-math-pending-proofs)
- [Complete finite mo-181683 proof](https://github.com/Atlas-did/mo-181683-finite-defect-proof)
- [Earlier paper and proof branches](https://github.com/Atlas-did/lean-lehmer-notes)

The owner is continuing mathematical research and platform submissions.
[PR #190196](https://github.com/lefttosolve2/open-math-agents/pull/190196) is open; official acceptance is pending.

## Key results

- **Local congruences without an omega bound** ([Lean source](lean/LehmerLocalCongruences.lean)):
  at each prime divisor p, k times the remaining totient-factor product is 1 modulo p.
  Quotient-two solutions divisible by 5 must have another prime factor congruent to 3 or 4 modulo 5.
  [Derivation and research plan](notes/LEHMER-LOCAL-CONGRUENCES.md).
- **Residue counts** ([Lean source](lean/LehmerResidueCounts.lean)): in that branch,
  if a and b count the other prime factors congruent to 3 and 4 modulo 5,
  then a + 3b is 3 modulo 4, and a + b is odd. No factor-count upper bound is assumed.

- **omega >= 8** (`lean/OmegaEight.lean`): if `k * n.totient = n - 1` with
  `0 < n`, `2 <= k`, then `n` has at least 8 distinct prime factors.
  (omega >= 7 was the Lehmer 1932 bound, formalized in `OmegaSeven.lean`.)
- **A037225 constraints** (`lean/A037225Constraints.lean`): restrictions on
  counterexamples, including the 2-adic constraint.
- **Eight-factor consequences** ([A037225OmegaEight.lean](lean/A037225OmegaEight.lean)):
  composite divisibility counterexamples have at least eight distinct prime factors;
  positive quotient-two solutions satisfy `512 | n - 1`.
- **OEIS A158110**: coefficients `a_0 .. a_14` of
  `exp(sum 2^{n^3} x^n / n)`. The new
  [general coefficient recurrence](lean/OEIS158110Recurrence.lean) derives from the
  formal logarithmic derivative; [a_14](lean/OEIS158110Fourteen.lean) is an 825-digit
  integer certified by that recurrence. See [the proof notes](notes/A158110-RECURRENCE.md).
- Supporting material: KPhi family, obstructions, extension examples,
  literature audits, review notes.

## Layout

```
lean/      Lake project sources (Lean 4.36.0, Mathlib v4.36.0) and audits
notes/     research log, summaries, platform scouting, scripts
results/   verification logs, verdict JSONs, standalone Lean exports
archive/   historical releases, remaining notes, witnesses and unverified experiments
```

## Pull requests

- `lean-lehmer-notes` PR #1 (small-omega) and #2 (omega >= 7): merged.
- PR #3 (A037225 constraints) and #4 (omega >= 8): listed as open in the 2026-12-04 snapshot; this repository has no open pull requests as of 2026-12-08.


## Local re-verification, 2026-12-08

A full local recheck of 31 source files was run on 2026-12-08 (Lean 4.36.0 + Mathlib v4.36.0):
every file compiled, and the main declarations were audited with `#print axioms`; all reports are
limited to `propext`, `Classical.choice`, `Quot.sound` (Wieferich's `add_pow_modEq_sq` only needs
`propext`). Per-file logs are indexed in [results/INDEX-2026-12-08.md](results/INDEX-2026-12-08.md).

Highlights: `KPhi.lean`, `Lehmer5.lean`, `LehmerExtension.lean`, `KPhiSmallOmega.lean`,
`LehmerSmallOmega.lean`, `OmegaSeven/OmegaEight`, `A037225Constraints`, `OEIS158110` family and the
Tamarkin/Wieferich/Mcriterion support files all pass. A compact table is kept in the
[platform-proofs repository](https://github.com/Atlas-did/open-math-pending-proofs/blob/main/docs/VERIFICATION-SUMMARY-2026-12-08.md).

## Status

Written up for release; pending submission decisions. The repository is a
snapshot of the working tree, updated 2026-12-04. The recurrence and fourteenth
coefficient passed Lean 4.36 compilation and axiom audits; the full
`lake build LehmerResearch KPhiUniform` target also passes.
