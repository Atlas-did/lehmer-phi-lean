import Mathlib

/-!
An algebraic prerequisite for the iterated-averages theorem (MO 68595).
Source: Grinberg-edited "Integrality of iterated averages and pointwise prime powers",
Section 1, the averaging-polynomial congruence used in the difference criterion.
These lemmas do not prove the full iterated-integrality theorem.
-/

namespace Tamarkin

open Polynomial

/-- In characteristic p, the p-term geometric polynomial is the (p-1)st difference polynomial. -/
theorem averaging_polynomial_mod_prime {p : ℕ} (hp : p.Prime) :
    (∑ i ∈ Finset.range p, (X : Polynomial (ZMod p)) ^ i) = (X - 1) ^ (p - 1) := by
  have : Fact p.Prime := ⟨hp⟩
  apply mul_right_cancel₀ (show (X - 1 : Polynomial (ZMod p)) ≠ 0 by
    simpa using (Polynomial.X_sub_C_ne_zero (1 : ZMod p)))
  calc
    (∑ i ∈ Finset.range p, (X : Polynomial (ZMod p)) ^ i) * (X - 1) = X ^ p - 1 :=
      geom_sum_mul _ _
    _ = (X - 1) ^ p := by rw [sub_pow_char]; simp
    _ = (X - 1) ^ (p - 1) * (X - 1) := by
      rw [← pow_succ, Nat.sub_add_cancel hp.one_le]

/-- Over the integers, the discrepancy has every coefficient divisible by p. -/
theorem averaging_polynomial_lift {p : ℕ} (hp : p.Prime) :
    ∃ B : Polynomial ℤ,
      (∑ i ∈ Finset.range p, (X : Polynomial ℤ) ^ i) =
        (X - 1) ^ (p - 1) + C (p : ℤ) * B := by
  have hmap :
      Polynomial.map (Int.castRingHom (ZMod p))
        ((∑ i ∈ Finset.range p, (X : Polynomial ℤ) ^ i) - (X - 1) ^ (p - 1)) = 0 := by
    simp only [Polynomial.map_sub, Polynomial.map_sum, Polynomial.map_pow,
      Polynomial.map_X, Polynomial.map_one]
    rw [averaging_polynomial_mod_prime hp, sub_self]
  have hdvd : C (p : ℤ) ∣
      (∑ i ∈ Finset.range p, (X : Polynomial ℤ) ^ i) - (X - 1) ^ (p - 1) := by
    apply (Polynomial.C_dvd_iff_dvd_coeff _ _).mpr
    intro i
    apply (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mp
    have hc := congrArg (fun Q : Polynomial (ZMod p) => Q.coeff i) hmap
    simpa only [Polynomial.coeff_map, Polynomial.coeff_zero, Int.coe_castRingHom] using hc
  obtain ⟨B, hB⟩ := hdvd
  refine ⟨B, ?_⟩
  linear_combination hB

/-- The lift remains valid on substituting a shift operator, including in a noncommutative ring. -/
theorem averaging_operator_identity {p : ℕ} (hp : p.Prime)
    {A : Type*} [Ring A] [Algebra ℤ A] (E : A) :
    ∃ B : Polynomial ℤ,
      (∑ i ∈ Finset.range p, E ^ i) =
        (E - 1) ^ (p - 1) + (p : A) * Polynomial.aeval E B := by
  obtain ⟨B, hB⟩ := averaging_polynomial_lift hp
  refine ⟨B, ?_⟩
  simpa using congrArg (Polynomial.aeval E) hB

/-- The depth-one congruence works for any finite sum of integers. -/
theorem sum_prime_powers_dvd_iff {p : ℕ} (hp : p.Prime)
    {ι : Type*} (s : Finset ι) (f : ι → ℤ) :
    (p : ℤ) ∣ (∑ i ∈ s, f i ^ p) ↔ (p : ℤ) ∣ (∑ i ∈ s, f i) := by
  have : Fact p.Prime := ⟨hp⟩
  rw [← ZMod.intCast_zmod_eq_zero_iff_dvd, ← ZMod.intCast_zmod_eq_zero_iff_dvd]
  simp only [Int.cast_sum, Int.cast_pow, ZMod.pow_card]

/-- Integrality of one rational quotient is exactly integer divisibility. -/
theorem integral_quotient_iff {p : ℕ} (hp : 0 < p) (a : ℤ) :
    (∃ z : ℤ, (a : ℚ) / (p : ℚ) = z) ↔ (p : ℤ) ∣ a := by
  have hpq : (p : ℚ) ≠ 0 := by exact_mod_cast (by omega : p ≠ 0)
  constructor
  · rintro ⟨z, hz⟩
    refine ⟨z, ?_⟩
    have hcast : (a : ℚ) = (p : ℚ) * (z : ℚ) := by
      have h := (div_eq_iff hpq).mp hz
      nlinarith only [h]
    exact_mod_cast hcast
  · rintro ⟨z, hz⟩
    refine ⟨z, ?_⟩
    rw [hz]
    push_cast
    field_simp

/-- The first-iterate case of the paper, without restricting the size of the finite window. -/
theorem first_average_prime_power {p : ℕ} (hp : p.Prime)
    {ι : Type*} (s : Finset ι) (f : ι → ℤ) :
    (∃ z : ℤ, ((∑ i ∈ s, f i ^ p : ℤ) : ℚ) / p = z) ↔
      (∃ z : ℤ, ((∑ i ∈ s, f i : ℤ) : ℚ) / p = z) := by
  rw [integral_quotient_iff hp.pos, integral_quotient_iff hp.pos]
  exact sum_prime_powers_dvd_iff hp s f

end Tamarkin
