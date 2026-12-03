# Lehmer-type bounds for k·φ(n) = n − 1

Lean 4 formalization of two bounds on the number of distinct prime factors of
solutions of `k · φ(n) = n − 1` (k ≥ 2).

## Main result (new)

```lean
theorem seven_le_omega {n k : ℕ} (hn : 0 < n) (hk : 2 ≤ k)
    (h : k * n.totient = n - 1) : 7 ≤ n.primeFactors.card
```

Every solution (for any k ≥ 2) has at least seven distinct prime factors.
This is Lehmer's 1932 bound, proved here by elementary means.

Proof outline:

- any solution is odd and squarefree (structural lemmas);
- for squarefree n, `n / φ(n) = ∏ p/(p−1)`;
- a product bound over at most six primes ≥ 5:
  - without 3: `∏ p/(p−1) ≤ 4849845/2488320 < 2`;
  - with 3: `∏ p/(p−1) ≤ 3/2 · 85085/46080 < 3`;
- if 3 ∤ n then `k < n/φ(n) < 2`, contradicting k ≥ 2;
- if 3 | n then `k < 3`, so k = 2, but `four_le_quotient_of_three_dvd`
  gives k ≥ 4, a contradiction.

## Companion result (earlier bundle)

```lean
LehmerK.k_totient_ne_of_small_omega {n k : ℕ} (hk : 2 ≤ k) (hn : 0 < n)
    (hcard : n.primeFactors.card ≤ 5) : k * n.totient ≠ n - 1

LehmerK.totient_not_dvd_pred {n : ℕ} (hn : 1 < n) (hcomposite : ¬ n.Prime)
    (hcard : n.primeFactors.card ≤ 5) : ¬ n.totient ∣ n - 1

LehmerK.a037225_small_omega (n : ℕ)
    (hcard : (2 * n + 1).primeFactors.card ≤ 5) : ...
```

## Structural restrictions (no omega bound)

```lean
LehmerObstructions.prime_pred_dvd_totient
LehmerObstructions.prime_not_dvd_prime_pred
LehmerObstructions.quotient_mod_three
LehmerObstructions.four_le_quotient_of_three_dvd
```

## Honest positioning

**This is not new mathematics.**

Lehmer (1932) proved that any composite n with φ(n) ∣ n − 1 is odd,
squarefree and has ω(n) ≥ 7. Later work extended the bound; Burcsi,
Czirbusz and Farkas (2011) report a computational bound ω(n) ≥ 15.

Our contribution is a formalization: a self-contained elementary proof of
the classical ω ≥ 7 bound, kernel-checked in Lean 4, with no such
formalization previously available in Mathlib or FormalConjectures.
The result is weaker than the best known computational bound.

## Verification

Requirements: Lean 4.36.0 and Mathlib v4.36.0.

```
lake update
lake build LehmerFamily
lake env lean OmegaSevenAudit.lean
lake env lean KPhiSmallOmegaAudit.lean   # optional, needs the audit file
```

Axiom audit: every theorem depends only on `propext`, `Classical.choice`,
`Quot.sound`. See `AUDIT.md`.

## File map

```
Structure.lean            odd and squarefree solutions
Lehmer2..5.lean           k=2 cases for 2..5 prime factors
LehmerSmallOmega.lean     dense part of the omega <= 5 argument
KPhiSmallOmega.lean       omega <= 5 for all k >= 2
LehmerObstructions.lean   structural restrictions, no omega bound
OmegaSeven.lean           omega >= 7 for all k >= 2
OmegaSevenAudit.lean      axiom audit
```

## License

To be chosen (Apache-2.0 suggested, matching Mathlib).
