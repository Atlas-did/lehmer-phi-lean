import A037225Constraints
import OmegaEight

/-!
# A037225 consequences of the eight-prime-factor bound

These strengthen the earlier seven-factor constraints. They give necessary
conditions on counterexamples; neither open A037225 conjecture is closed.
-/

namespace LehmerA037225

/-- A composite solution of Lehmer's divisibility problem has at least eight
distinct prime factors. -/
theorem omega_ge_eight_of_dvd {m : ℕ} (hm : 1 < m) (hcomp : ¬ m.Prime)
    (h : m.totient ∣ m - 1) : 8 ≤ m.primeFactors.card := by
  obtain ⟨k, hk⟩ := h
  have hk0 : k ≠ 0 := by
    intro e
    subst e
    simp at hk
    omega
  have hk1 : k ≠ 1 := by
    intro e
    subst e
    have hphi : m.totient = m - 1 := by simpa using hk.symm
    exact hcomp ((Nat.totient_eq_iff_prime (by omega)).mp hphi)
  have hk2 : 2 ≤ k := by omega
  have heq : k * m.totient = m - 1 := by
    rw [mul_comm]
    exact hk.symm
  exact LehmerEight.eight_le_omega (by omega) hk2 heq

/-- Every positive solution of the quotient-two equation satisfies 512 ∣ m - 1. -/
theorem h4_mod_512 {m : ℕ} (hm : 0 < m)
    (h : 2 * m.totient = m - 1) : 512 ∣ m - 1 := by
  have h8 := LehmerEight.eight_le_omega hm (by omega) h
  have hpow := pow_two_dvd_pred hm h
  have h9 : 9 ≤ m.primeFactors.card + 1 := by omega
  have hdvd : (2 : ℕ) ^ 9 ∣ 2 ^ (m.primeFactors.card + 1) := Nat.pow_dvd_pow 2 h9
  have h512 : (512 : ℕ) = 2 ^ 9 := by norm_num
  rw [h512]
  exact hdvd.trans hpow

/-- The H4 counterexample constraints, strengthened to eight prime factors and
the congruence m ≡ 1 (mod 512). -/
theorem h4_counterexample_constraints_eight {m : ℕ} (hm : 1 < m) (h4 : m % 4 = 1)
    (h : 2 * m.totient = m - 1) :
    Squarefree m ∧ Odd m ∧ ¬ 3 ∣ m ∧ 8 ≤ m.primeFactors.card ∧ 512 ∣ m - 1 := by
  obtain ⟨hsq, hodd, h3, _⟩ := h4_counterexample_constraints hm h4 h
  exact ⟨hsq, hodd, h3, LehmerEight.eight_le_omega (by omega) (by omega) h,
    h4_mod_512 (by omega) h⟩

end LehmerA037225
