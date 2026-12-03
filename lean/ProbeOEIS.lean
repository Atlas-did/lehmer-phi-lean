import Mathlib

open PowerSeries

namespace Test158110

noncomputable def logSeries (q m : ℕ) : ℚ⟦X⟧ :=
  mk fun n => if n = 0 then 0 else (q : ℚ) ^ (n ^ m) / n

noncomputable def F : ℚ⟦X⟧ := subst (logSeries 2 3) (exp ℚ)

noncomputable def a (n : ℕ) : ℚ := coeff n F

lemma coeff_L_one : coeff 1 (logSeries 2 3) = 2 := by
  unfold logSeries
  rw [coeff_mk]
  norm_num

lemma coeff_L_two : coeff 2 (logSeries 2 3) = 128 := by
  unfold logSeries
  rw [coeff_mk]
  norm_num

lemma constantCoeff_L : constantCoeff (logSeries 2 3) = 0 := by
  unfold logSeries
  rw [constantCoeff_mk]
  simp

lemma hasSubst_L : HasSubst (logSeries 2 3) := by
  apply HasSubst.of_constantCoeff_zero
  exact constantCoeff_L

lemma deriv_F : d⁄dX F = F * d⁄dX (logSeries 2 3) := by
  rw [F, derivative_subst hasSubst_L, derivative_exp]

lemma a_zero : a 0 = 1 := by
  rw [a, F, coeff_subst' hasSubst_L]
  rw [finsum_eq_single _ 0]
  · simp [coeff_exp]
  · intro d hd
    have h0 : coeff 0 (logSeries 2 3 ^ d) = 0 := by
      rw [coeff_zero_eq_constantCoeff, map_pow, constantCoeff_L, zero_pow hd]
    rw [h0, smul_zero]

lemma a_one : a 1 = 2 := by
  have h2 : coeff 0 (d⁄dX F) = coeff 0 (F * d⁄dX (logSeries 2 3)) := by rw [deriv_F]
  rw [coeff_derivative, coeff_mul] at h2
  simp only [Finset.HasAntidiagonal.antidiagonal_zero, Finset.mem_singleton,
    Finset.sum_singleton] at h2
  have hL : coeff 0 (d⁄dX (logSeries 2 3)) = 2 := by
    rw [coeff_derivative, coeff_L_one]
    norm_num
  have hF0 : coeff 0 F = 1 := a_zero
  rw [hL, hF0] at h2
  norm_num at h2
  rw [a]
  simpa using h2


lemma a_two : a 2 = 130 := by
  have h2 : coeff 1 (d⁄dX F) = coeff 1 (F * d⁄dX (logSeries 2 3)) := by rw [deriv_F]
  rw [coeff_derivative, coeff_mul] at h2
  have hanti : Finset.HasAntidiagonal.antidiagonal (1:ℕ) = ({(0,1),(1,0)} : Finset (ℕ×ℕ)) := by decide
  rw [hanti] at h2
  simp at h2
  have hL0 : coeff 0 (d⁄dX (logSeries 2 3)) = 2 := by
    rw [coeff_derivative, coeff_L_one]
    norm_num
  have hL1 : coeff 1 (d⁄dX (logSeries 2 3)) = 256 := by
    rw [coeff_derivative, coeff_L_two]
    norm_num
  have hF0 : coeff 0 F = 1 := a_zero
  have hF1 : coeff 1 F = 2 := a_one
  have hF0' : constantCoeff F = 1 := by
    rw [← coeff_zero_eq_constantCoeff]
    exact a_zero
  have hL0' : constantCoeff (d⁄dX (logSeries 2 3)) = 2 := by
    rw [← coeff_zero_eq_constantCoeff]
    exact hL0
  rw [hL0', hL1, hF0', hF1] at h2
  norm_num at h2
  rw [a]
  linarith

end Test158110
