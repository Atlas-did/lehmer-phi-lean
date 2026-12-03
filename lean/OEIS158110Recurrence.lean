import OEIS158110

/-!
# A reusable coefficient recurrence for OEIS A158110

The logarithmic derivative of F = exp(∑ 2^(n^3) X^n / n) gives
(n+1) a(n+1) = ∑_{i=0}^n a(i) 2^((n-i+1)^3).
This is an exact identity of rational coefficients, with no finite-range assumption.
-/

open PowerSeries

namespace OeisA158110

theorem coeff_derivative_logSeries (n : ℕ) :
    coeff n (d⁄dX (logSeries 2 3)) = (2 : ℚ) ^ ((n + 1) ^ 3) := by
  rw [coeff_derivative]
  unfold logSeries
  rw [coeff_mk]
  simp only [Nat.add_eq_zero_iff, Nat.one_ne_zero, and_false, ↓reduceIte]
  have hn : (n : ℚ) + 1 ≠ 0 := by positivity
  push_cast
  exact div_mul_cancel₀ _ hn

/-- Exact recurrence for every coefficient, derived from the formal derivative identity. -/
theorem coefficient_recurrence (n : ℕ) :
    ((n : ℚ) + 1) * a (n + 1) =
      ∑ i ∈ Finset.range (n + 1), a i * (2 : ℚ) ^ ((n - i + 1) ^ 3) := by
  have h := congrArg (coeff n) deriv_F
  rw [coeff_derivative, coeff_mul,
    Finset.Nat.sum_antidiagonal_eq_sum_range_succ (fun i j => coeff i F * coeff j (d⁄dX (logSeries 2 3))) n] at h
  simp_rw [coeff_derivative_logSeries] at h
  simpa [a, mul_comm] using h

end OeisA158110
