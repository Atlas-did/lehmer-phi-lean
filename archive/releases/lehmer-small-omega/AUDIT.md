# Axiom audit

Produced by `lake env lean KPhiSmallOmegaAudit.lean` (Lean 4.36.0, Mathlib v4.36.0):

```
'LehmerK.totient_lower_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'LehmerK.k_totient_ne_of_small_omega' depends on axioms: [propext, Classical.choice, Quot.sound]
'LehmerK.totient_not_dvd_pred' depends on axioms: [propext, Classical.choice, Quot.sound]
'LehmerK.six_le_prime_factors_card' depends on axioms: [propext, Classical.choice, Quot.sound]
'LehmerK.a037225_small_omega' depends on axioms: [propext, Classical.choice, Quot.sound]
```

Bundle audits:

```
KPhiSmallOmegaBundleAudit.lean    PASS (0 error)
LehmerSmallOmegaBundleAudit.lean  PASS (0 error)
```

## omega >= 7 (2026-12-03)

`#print axioms LehmerSeven.seven_le_omega`:

```
'LehmerSeven.seven_le_omega' depends on axioms: [propext, Classical.choice, Quot.sound]
'LehmerSeven.three_not_dvd_case' depends on axioms: [propext, Classical.choice, Quot.sound]
'LehmerSeven.three_dvd_case' depends on axioms: [propext, Classical.choice, Quot.sound]
'LehmerSeven.prod_ratio_le' depends on axioms: [propext, Classical.choice, Quot.sound]
```

Statement:

```lean
@LehmerSeven.seven_le_omega :
  ∀ {n k : ℕ}, 0 < n → 2 ≤ k → k * n.totient = n - 1 → 7 ≤ n.primeFactors.card
```
