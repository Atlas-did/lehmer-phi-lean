# Release notes 0.2.0

## Added

- `OmegaSeven.lean`: for every k ≥ 2 and n > 0,
  `k * φ(n) = n - 1` implies `7 ≤ ω(n)`.
  This is Lehmer's 1932 bound, with an elementary proof.
- `LehmerObstructions.lean`: structural restrictions with no omega bound
  (p−1 | φ(n); p ∤ q−1 for distinct prime factors; 3 | n ⇒ k ≡ 1 mod 3;
  3 | n ⇒ k ≥ 4).

## Verified

- Standalone build from a clean copy: 18270 jobs, success.
- `OmegaSevenAudit.lean`: only propext / Classical.choice / Quot.sound.

## Positioning

Not new mathematics: Lehmer (1932) proved odd, squarefree, ω ≥ 7.
Burcsi, Czirbusz, Farkas (2011) report a computational bound ω ≥ 15.
Our contribution is a kernel-checked, elementary formalization of the
classical ω ≥ 7 bound, which is weaker than the best known bound.

## Publishing steps (suggested)

1. Copy `OmegaSeven.lean`, `LehmerObstructions.lean`, `OmegaSevenAudit.lean`
   into the repo root.
2. Update `AxiomAudit.lean`, `README.md`, `docs/proof.md`.
3. Commit on a new branch `omega-seven` and open a PR; do not reuse
   `publish-small-omega` without review.
