import Mathlib

/-!
# OEIS A158110, warmup coefficients a_0, a_1, a_2

The sequence is the coefficients of exp(∑_{n≥1} 2^{n^3} x^n / n).
The first three coefficients are 1, 2, 130.

Proof: let F = exp(L), L = ∑ 2^{n^3} x^n / n.  Then F' = L' F and the
coefficients are read off recursively.
-/

set_option exponentiation.threshold 4096

open PowerSeries

namespace OeisA158110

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

/-- The constant term: the constant term of a composition is the outer one. -/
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
  simp only [Finset.HasAntidiagonal.antidiagonal_zero, Finset.sum_singleton] at h2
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
  have hF0' : constantCoeff F = 1 := by
    rw [← coeff_zero_eq_constantCoeff]
    exact a_zero
  have hL0' : constantCoeff (d⁄dX (logSeries 2 3)) = 2 := by
    rw [← coeff_zero_eq_constantCoeff]
    exact hL0
  have hF1 : coeff 1 F = 2 := a_one
  rw [hL0', hL1, hF0', hF1] at h2
  norm_num at h2
  rw [a]
  linarith


lemma a_three : a 3 = 44739500 := by
  have h2 : coeff 2 (d⁄dX F) = coeff 2 (F * d⁄dX (logSeries 2 3)) := by rw [deriv_F]
  rw [coeff_derivative, coeff_mul] at h2
  have hanti : Finset.HasAntidiagonal.antidiagonal (2:ℕ) = ({(0,2),(1,1),(2,0)} : Finset (ℕ×ℕ)) := by decide
  rw [hanti] at h2
  simp at h2
  have hL2 : coeff 2 (d⁄dX (logSeries 2 3)) = 134217728 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL1 : coeff 1 (d⁄dX (logSeries 2 3)) = 256 := by
    rw [coeff_derivative, coeff_L_two]
    norm_num
  have hL0 : coeff 0 (d⁄dX (logSeries 2 3)) = 2 := by
    rw [coeff_derivative, coeff_L_one]
    norm_num
  have hF0' : constantCoeff F = 1 := by
    rw [← coeff_zero_eq_constantCoeff]
    exact a_zero
  have hL0' : constantCoeff (d⁄dX (logSeries 2 3)) = 2 := by
    rw [← coeff_zero_eq_constantCoeff]
    exact hL0
  have hF1 : coeff 1 F = 2 := a_one
  have hF2 : coeff 2 F = 130 := a_two
  rw [hL0', hL1, hL2, hF0', hF1, hF2] at h2
  norm_num at h2
  rw [a]
  linarith


lemma a_four : a 4 = 4611686018516874838 := by
  have h2 : coeff 3 (d⁄dX F) = coeff 3 (F * d⁄dX (logSeries 2 3)) := by rw [deriv_F]
  rw [coeff_derivative, coeff_mul] at h2
  have hanti : Finset.HasAntidiagonal.antidiagonal (3:ℕ) = ({(0,3),(1,2),(2,1),(3,0)} : Finset (ℕ×ℕ)) := by decide
  rw [hanti] at h2
  simp at h2
  have hL3 : coeff 3 (d⁄dX (logSeries 2 3)) = 18446744073709551616 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL2 : coeff 2 (d⁄dX (logSeries 2 3)) = 134217728 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL1 : coeff 1 (d⁄dX (logSeries 2 3)) = 256 := by
    rw [coeff_derivative, coeff_L_two]
    norm_num
  have hL0 : coeff 0 (d⁄dX (logSeries 2 3)) = 2 := by
    rw [coeff_derivative, coeff_L_one]
    norm_num
  have hF0' : constantCoeff F = 1 := by
    rw [← coeff_zero_eq_constantCoeff]
    exact a_zero
  have hL0' : constantCoeff (d⁄dX (logSeries 2 3)) = 2 := by
    rw [← coeff_zero_eq_constantCoeff]
    exact hL0
  have hF1 : coeff 1 F = 2 := a_one
  have hF2 : coeff 2 F = 130 := a_two
  have hF3 : coeff 3 F = 44739500 := a_three
  rw [hL0', hL1, hL2, hL3, hF0', hF1, hF2, hF3] at h2
  norm_num at h2
  rw [a]
  linarith


lemma a_five : a 5 = 8507059173023461595807737228465099196 := by
  have h2 : coeff 4 (d⁄dX F) = coeff 4 (F * d⁄dX (logSeries 2 3)) := by rw [deriv_F]
  rw [coeff_derivative, coeff_mul] at h2
  have hanti : Finset.HasAntidiagonal.antidiagonal (4:ℕ) = ({(0,4),(1,3),(2,2),(3,1),(4,0)} : Finset (ℕ×ℕ)) := by decide
  rw [hanti] at h2
  simp at h2
  have hL4 : coeff 4 (d⁄dX (logSeries 2 3)) = 42535295865117307932921825928971026432 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL3 : coeff 3 (d⁄dX (logSeries 2 3)) = 18446744073709551616 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL2 : coeff 2 (d⁄dX (logSeries 2 3)) = 134217728 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL1 : coeff 1 (d⁄dX (logSeries 2 3)) = 256 := by
    rw [coeff_derivative, coeff_L_two]
    norm_num
  have hL0 : coeff 0 (d⁄dX (logSeries 2 3)) = 2 := by
    rw [coeff_derivative, coeff_L_one]
    norm_num
  have hF0' : constantCoeff F = 1 := by
    rw [← coeff_zero_eq_constantCoeff]
    exact a_zero
  have hL0' : constantCoeff (d⁄dX (logSeries 2 3)) = 2 := by
    rw [← coeff_zero_eq_constantCoeff]
    exact hL0
  have hF1 : coeff 1 F = 2 := a_one
  have hF2 : coeff 2 F = 130 := a_two
  have hF3 : coeff 3 F = 44739500 := a_three
  have hF4 : coeff 4 F = 4611686018516874838 := a_four
  rw [hL0', hL1, hL2, hL3, hL4, hF0', hF1, hF2, hF3, hF4] at h2
  norm_num at h2
  rw [a]
  linarith


lemma a_six : a 6 = 17552048611426197782986337964292523732529439672780432120964458900 := by
  have h2 : coeff 5 (d⁄dX F) = coeff 5 (F * d⁄dX (logSeries 2 3)) := by rw [deriv_F]
  rw [coeff_derivative, coeff_mul] at h2
  have hanti : Finset.HasAntidiagonal.antidiagonal (5:ℕ) = ({(0,5),(1,4),(2,3),(3,2),(4,1),(5,0)} : Finset (ℕ×ℕ)) := by decide
  rw [hanti] at h2
  simp at h2
  have hL5 : coeff 5 (d⁄dX (logSeries 2 3)) = 105312291668557186697918027683670432318895095400549111254310977536 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL4 : coeff 4 (d⁄dX (logSeries 2 3)) = 42535295865117307932921825928971026432 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL3 : coeff 3 (d⁄dX (logSeries 2 3)) = 18446744073709551616 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL2 : coeff 2 (d⁄dX (logSeries 2 3)) = 134217728 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL1 : coeff 1 (d⁄dX (logSeries 2 3)) = 256 := by
    rw [coeff_derivative, coeff_L_two]
    norm_num
  have hL0 : coeff 0 (d⁄dX (logSeries 2 3)) = 2 := by
    rw [coeff_derivative, coeff_L_one]
    norm_num
  have hF0' : constantCoeff F = 1 := by
    rw [← coeff_zero_eq_constantCoeff]
    exact a_zero
  have hL0' : constantCoeff (d⁄dX (logSeries 2 3)) = 2 := by
    rw [← coeff_zero_eq_constantCoeff]
    exact hL0
  have hF1 : coeff 1 F = 2 := a_one
  have hF2 : coeff 2 F = 130 := a_two
  have hF3 : coeff 3 F = 44739500 := a_three
  have hF4 : coeff 4 F = 4611686018516874838 := a_four
  have hF5 : coeff 5 F = 8507059173023461595807737228465099196 := a_five
  rw [hL0', hL1, hL2, hL3, hL4, hL5, hF0', hF1, hF2, hF3, hF4, hF5] at h2
  norm_num at h2
  rw [a]
  linarith


lemma a_seven : a 7 = 2559708276774633383494219749221079175031270379776737578308817363816236641757833871589491080504521055640 := by
  have h2 : coeff 6 (d⁄dX F) = coeff 6 (F * d⁄dX (logSeries 2 3)) := by rw [deriv_F]
  rw [coeff_derivative, coeff_mul] at h2
  have hanti : Finset.HasAntidiagonal.antidiagonal (6:ℕ) = ({(0,6),(1,5),(2,4),(3,3),(4,2),(5,1),(6,0)} : Finset (ℕ×ℕ)) := by decide
  rw [hanti] at h2
  simp at h2
  have hL6 : coeff 6 (d⁄dX (logSeries 2 3)) = 17917957937422433684459538244547554224973163977877196279199912807710334969441287563047019946172856926208 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL5 : coeff 5 (d⁄dX (logSeries 2 3)) = 105312291668557186697918027683670432318895095400549111254310977536 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL4 : coeff 4 (d⁄dX (logSeries 2 3)) = 42535295865117307932921825928971026432 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL3 : coeff 3 (d⁄dX (logSeries 2 3)) = 18446744073709551616 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL2 : coeff 2 (d⁄dX (logSeries 2 3)) = 134217728 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL1 : coeff 1 (d⁄dX (logSeries 2 3)) = 256 := by
    rw [coeff_derivative, coeff_L_two]
    norm_num
  have hL0 : coeff 0 (d⁄dX (logSeries 2 3)) = 2 := by
    rw [coeff_derivative, coeff_L_one]
    norm_num
  have hF0' : constantCoeff F = 1 := by
    rw [← coeff_zero_eq_constantCoeff]
    exact a_zero
  have hL0' : constantCoeff (d⁄dX (logSeries 2 3)) = 2 := by
    rw [← coeff_zero_eq_constantCoeff]
    exact hL0
  have hF1 : coeff 1 F = 2 := a_one
  have hF2 : coeff 2 F = 130 := a_two
  have hF3 : coeff 3 F = 44739500 := a_three
  have hF4 : coeff 4 F = 4611686018516874838 := a_four
  have hF5 : coeff 5 F = 8507059173023461595807737228465099196 := a_five
  have hF6 : coeff 6 F = 17552048611426197782986337964292523732529439672780432120964458900 := a_six
  rw [hL0', hL1, hL2, hL3, hL4, hL5, hL6, hF0', hF1, hF2, hF3, hF4, hF5, hF6] at h2
  norm_num at h2
  rw [a]
  linarith


lemma a_eight : a 8 = 1675975991242824637446753124775730765934920727574054291631998729731987492198691814258586561369747521637331256567219118579003587648582178525120556012431846 := by
  have h2 : coeff 7 (d⁄dX F) = coeff 7 (F * d⁄dX (logSeries 2 3)) := by rw [deriv_F]
  rw [coeff_derivative, coeff_mul] at h2
  have hanti : Finset.HasAntidiagonal.antidiagonal (7:ℕ) = ({(0,7),(1,6),(2,5),(3,4),(4,3),(5,2),(6,1),(7,0)} : Finset (ℕ×ℕ)) := by decide
  rw [hanti] at h2
  simp at h2
  have hL7 : coeff 7 (d⁄dX (logSeries 2 3)) = 13407807929942597099574024998205846127479365820592393377723561443721764030073546976801874298166903427690031858186486050853753882811946569946433649006084096 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL6 : coeff 6 (d⁄dX (logSeries 2 3)) = 17917957937422433684459538244547554224973163977877196279199912807710334969441287563047019946172856926208 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL5 : coeff 5 (d⁄dX (logSeries 2 3)) = 105312291668557186697918027683670432318895095400549111254310977536 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL4 : coeff 4 (d⁄dX (logSeries 2 3)) = 42535295865117307932921825928971026432 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL3 : coeff 3 (d⁄dX (logSeries 2 3)) = 18446744073709551616 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL2 : coeff 2 (d⁄dX (logSeries 2 3)) = 134217728 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL1 : coeff 1 (d⁄dX (logSeries 2 3)) = 256 := by
    rw [coeff_derivative, coeff_L_two]
    norm_num
  have hL0 : coeff 0 (d⁄dX (logSeries 2 3)) = 2 := by
    rw [coeff_derivative, coeff_L_one]
    norm_num
  have hF0' : constantCoeff F = 1 := by
    rw [← coeff_zero_eq_constantCoeff]
    exact a_zero
  have hL0' : constantCoeff (d⁄dX (logSeries 2 3)) = 2 := by
    rw [← coeff_zero_eq_constantCoeff]
    exact hL0
  have hF1 : coeff 1 F = 2 := a_one
  have hF2 : coeff 2 F = 130 := a_two
  have hF3 : coeff 3 F = 44739500 := a_three
  have hF4 : coeff 4 F = 4611686018516874838 := a_four
  have hF5 : coeff 5 F = 8507059173023461595807737228465099196 := a_five
  have hF6 : coeff 6 F = 17552048611426197782986337964292523732529439672780432120964458900 := a_six
  have hF7 : coeff 7 F = 2559708276774633383494219749221079175031270379776737578308817363816236641757833871589491080504521055640 := a_seven
  rw [hL0', hL1, hL2, hL3, hL4, hL5, hL6, hL7, hF0', hF1, hF2, hF3, hF4, hF5, hF6, hF7] at h2
  norm_num at h2
  rw [a]
  linarith


lemma a_nine : a 9 = 313779328745357499661012093578291984816817101316841947187044658988095710911507704819990608582354794528636270954957764059631681826145672028044291383999259744612782064882591661273154336737609789845068834224737289203165292 := by
  have h2 : coeff 8 (d⁄dX F) = coeff 8 (F * d⁄dX (logSeries 2 3)) := by rw [deriv_F]
  rw [coeff_derivative, coeff_mul] at h2
  have hanti : Finset.HasAntidiagonal.antidiagonal (8:ℕ) = ({(0,8),(1,7),(2,6),(3,5),(4,4),(5,3),(6,2),(7,1),(8,0)} : Finset (ℕ×ℕ)) := by decide
  rw [hanti] at h2
  simp at h2
  have hL8 : coeff 8 (d⁄dX (logSeries 2 3)) = 2824013958708217496949108842204627863351353911851577524683401930862693830361198499905873920995229996970897865498283996578123296865878390947626553088486946106430796091482716120572632072492703527723757359478834530365734912 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL7 : coeff 7 (d⁄dX (logSeries 2 3)) = 13407807929942597099574024998205846127479365820592393377723561443721764030073546976801874298166903427690031858186486050853753882811946569946433649006084096 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL6 : coeff 6 (d⁄dX (logSeries 2 3)) = 17917957937422433684459538244547554224973163977877196279199912807710334969441287563047019946172856926208 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL5 : coeff 5 (d⁄dX (logSeries 2 3)) = 105312291668557186697918027683670432318895095400549111254310977536 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL4 : coeff 4 (d⁄dX (logSeries 2 3)) = 42535295865117307932921825928971026432 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL3 : coeff 3 (d⁄dX (logSeries 2 3)) = 18446744073709551616 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL2 : coeff 2 (d⁄dX (logSeries 2 3)) = 134217728 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL1 : coeff 1 (d⁄dX (logSeries 2 3)) = 256 := by
    rw [coeff_derivative, coeff_L_two]
    norm_num
  have hL0 : coeff 0 (d⁄dX (logSeries 2 3)) = 2 := by
    rw [coeff_derivative, coeff_L_one]
    norm_num
  have hF0' : constantCoeff F = 1 := by
    rw [← coeff_zero_eq_constantCoeff]
    exact a_zero
  have hL0' : constantCoeff (d⁄dX (logSeries 2 3)) = 2 := by
    rw [← coeff_zero_eq_constantCoeff]
    exact hL0
  have hF1 : coeff 1 F = 2 := a_one
  have hF2 : coeff 2 F = 130 := a_two
  have hF3 : coeff 3 F = 44739500 := a_three
  have hF4 : coeff 4 F = 4611686018516874838 := a_four
  have hF5 : coeff 5 F = 8507059173023461595807737228465099196 := a_five
  have hF6 : coeff 6 F = 17552048611426197782986337964292523732529439672780432120964458900 := a_six
  have hF7 : coeff 7 F = 2559708276774633383494219749221079175031270379776737578308817363816236641757833871589491080504521055640 := a_seven
  have hF8 : coeff 8 F = 1675975991242824637446753124775730765934920727574054291631998729731987492198691814258586561369747521637331256567219118579003587648582178525120556012431846 := a_eight
  rw [hL0', hL1, hL2, hL3, hL4, hL5, hL6, hL7, hL8, hF0', hF1, hF2, hF3, hF4, hF5, hF6, hF7, hF8] at h2
  norm_num at h2
  rw [a]
  linarith


lemma a_ten : a 10 = 1071508607186267320948425049060001810561404811705533607443750388370351051124936123120757036306410857449618860074137116458821347919376208417687775944834254200004770735754533984993773025578790812952922161231509894567421777959899010796650401094223188316393121682501499018745536158217358269344177244472700 := by
  have h2 : coeff 9 (d⁄dX F) = coeff 9 (F * d⁄dX (logSeries 2 3)) := by rw [deriv_F]
  rw [coeff_derivative, coeff_mul] at h2
  have hanti : Finset.HasAntidiagonal.antidiagonal (9:ℕ) = ({(0,9),(1,8),(2,7),(3,6),(4,5),(5,4),(6,3),(7,2),(8,1),(9,0)} : Finset (ℕ×ℕ)) := by decide
  rw [hanti] at h2
  simp at h2
  have hL9 : coeff 9 (d⁄dX (logSeries 2 3)) = 10715086071862673209484250490600018105614048117055336074437503883703510511249361224931983788156958581275946729175531468251871452856923140435984577574698574803934567774824230985421074605062371141877954182153046474983581941267398767559165543946077062914571196477686542167660429831652624386837205668069376 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL8 : coeff 8 (d⁄dX (logSeries 2 3)) = 2824013958708217496949108842204627863351353911851577524683401930862693830361198499905873920995229996970897865498283996578123296865878390947626553088486946106430796091482716120572632072492703527723757359478834530365734912 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL7 : coeff 7 (d⁄dX (logSeries 2 3)) = 13407807929942597099574024998205846127479365820592393377723561443721764030073546976801874298166903427690031858186486050853753882811946569946433649006084096 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL6 : coeff 6 (d⁄dX (logSeries 2 3)) = 17917957937422433684459538244547554224973163977877196279199912807710334969441287563047019946172856926208 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL5 : coeff 5 (d⁄dX (logSeries 2 3)) = 105312291668557186697918027683670432318895095400549111254310977536 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL4 : coeff 4 (d⁄dX (logSeries 2 3)) = 42535295865117307932921825928971026432 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL3 : coeff 3 (d⁄dX (logSeries 2 3)) = 18446744073709551616 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL2 : coeff 2 (d⁄dX (logSeries 2 3)) = 134217728 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL1 : coeff 1 (d⁄dX (logSeries 2 3)) = 256 := by
    rw [coeff_derivative, coeff_L_two]
    norm_num
  have hL0 : coeff 0 (d⁄dX (logSeries 2 3)) = 2 := by
    rw [coeff_derivative, coeff_L_one]
    norm_num
  have hF0' : constantCoeff F = 1 := by
    rw [← coeff_zero_eq_constantCoeff]
    exact a_zero
  have hL0' : constantCoeff (d⁄dX (logSeries 2 3)) = 2 := by
    rw [← coeff_zero_eq_constantCoeff]
    exact hL0
  have hF1 : coeff 1 F = 2 := a_one
  have hF2 : coeff 2 F = 130 := a_two
  have hF3 : coeff 3 F = 44739500 := a_three
  have hF4 : coeff 4 F = 4611686018516874838 := a_four
  have hF5 : coeff 5 F = 8507059173023461595807737228465099196 := a_five
  have hF6 : coeff 6 F = 17552048611426197782986337964292523732529439672780432120964458900 := a_six
  have hF7 : coeff 7 F = 2559708276774633383494219749221079175031270379776737578308817363816236641757833871589491080504521055640 := a_seven
  have hF8 : coeff 8 F = 1675975991242824637446753124775730765934920727574054291631998729731987492198691814258586561369747521637331256567219118579003587648582178525120556012431846 := a_eight
  have hF9 : coeff 9 F = 313779328745357499661012093578291984816817101316841947187044658988095710911507704819990608582354794528636270954957764059631681826145672028044291383999259744612782064882591661273154336737609789845068834224737289203165292 := a_nine
  rw [hL0', hL1, hL2, hL3, hL4, hL5, hL6, hL7, hL8, hL9, hF0', hF1, hF2, hF3, hF4, hF5, hF6, hF7, hF8, hF9] at h2
  norm_num at h2
  rw [a]
  linarith


lemma a_eleven : a 11 = 4261196323053452394721094180223566124111897580819301248392507914618208400579479486512842880744793283679696143060590621899219590759326874913390107329953525860959093988080768071122793790560958127180815257587032971515221740846065889383046750812496520540157137003798599743049165186410239739272778047184831938196979377141063698250456207791228854814424431936011182173731471994358949535495246534171938023400 := by
  have h2 : coeff 10 (d⁄dX F) = coeff 10 (F * d⁄dX (logSeries 2 3)) := by rw [deriv_F]
  rw [coeff_derivative, coeff_mul] at h2
  have hanti : Finset.HasAntidiagonal.antidiagonal (10:ℕ) = ({(0,10),(1,9),(2,8),(3,7),(4,6),(5,5),(6,4),(7,3),(8,2),(9,1),(10,0)} : Finset (ℕ×ℕ)) := by decide
  rw [hanti] at h2
  simp at h2
  have hL0 : coeff 0 (d⁄dX (logSeries 2 3)) = 2 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL1 : coeff 1 (d⁄dX (logSeries 2 3)) = 256 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL2 : coeff 2 (d⁄dX (logSeries 2 3)) = 134217728 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL3 : coeff 3 (d⁄dX (logSeries 2 3)) = 18446744073709551616 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL4 : coeff 4 (d⁄dX (logSeries 2 3)) = 42535295865117307932921825928971026432 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL5 : coeff 5 (d⁄dX (logSeries 2 3)) = 105312291668557186697918027683670432318895095400549111254310977536 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL6 : coeff 6 (d⁄dX (logSeries 2 3)) = 17917957937422433684459538244547554224973163977877196279199912807710334969441287563047019946172856926208 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL7 : coeff 7 (d⁄dX (logSeries 2 3)) = 13407807929942597099574024998205846127479365820592393377723561443721764030073546976801874298166903427690031858186486050853753882811946569946433649006084096 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL8 : coeff 8 (d⁄dX (logSeries 2 3)) = 2824013958708217496949108842204627863351353911851577524683401930862693830361198499905873920995229996970897865498283996578123296865878390947626553088486946106430796091482716120572632072492703527723757359478834530365734912 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL9 : coeff 9 (d⁄dX (logSeries 2 3)) = 10715086071862673209484250490600018105614048117055336074437503883703510511249361224931983788156958581275946729175531468251871452856923140435984577574698574803934567774824230985421074605062371141877954182153046474983581941267398767559165543946077062914571196477686542167660429831652624386837205668069376 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL10 : coeff 10 (d⁄dX (logSeries 2 3)) = 46873159553587976341932035982459227365230873389012313732317587060800292406374274351641271688192726096903468215568615780026064419032555791696385323107749420708041489721165324033755588141366099592455573779080741542959920946734645413998127825084237271567303555308766878018954867729834034916722098200908497256002001208966748156777799481586848976036295451143298119249494880527435040917789084582051628187648 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hF0' : constantCoeff F = 1 := by
    rw [← coeff_zero_eq_constantCoeff]
    exact a_zero
  have hL0' : constantCoeff (d⁄dX (logSeries 2 3)) = 2 := by
    rw [← coeff_zero_eq_constantCoeff]
    have : coeff 0 (d⁄dX (logSeries 2 3)) = 2 := by
      rw [coeff_derivative, coeff_L_one]
      norm_num
    exact this
  have hF1 : coeff 1 F = 2 := a_one
  have hF2 : coeff 2 F = 130 := a_two
  have hF3 : coeff 3 F = 44739500 := a_three
  have hF4 : coeff 4 F = 4611686018516874838 := a_four
  have hF5 : coeff 5 F = 8507059173023461595807737228465099196 := a_five
  have hF6 : coeff 6 F = 17552048611426197782986337964292523732529439672780432120964458900 := a_six
  have hF7 : coeff 7 F = 2559708276774633383494219749221079175031270379776737578308817363816236641757833871589491080504521055640 := a_seven
  have hF8 : coeff 8 F = 1675975991242824637446753124775730765934920727574054291631998729731987492198691814258586561369747521637331256567219118579003587648582178525120556012431846 := a_eight
  have hF9 : coeff 9 F = 313779328745357499661012093578291984816817101316841947187044658988095710911507704819990608582354794528636270954957764059631681826145672028044291383999259744612782064882591661273154336737609789845068834224737289203165292 := a_nine
  have hF10 : coeff 10 F = 1071508607186267320948425049060001810561404811705533607443750388370351051124936123120757036306410857449618860074137116458821347919376208417687775944834254200004770735754533984993773025578790812952922161231509894567421777959899010796650401094223188316393121682501499018745536158217358269344177244472700 := a_ten
  rw [hF0', hL0', hL1, hL2, hL3, hL4, hL5, hL6, hL7, hL8, hL9, hL10, hF1, hF2, hF3, hF4, hF5, hF6, hF7, hF8, hF9, hF10] at h2
  norm_num at h2
  rw [a]
  linarith



lemma a_twelve : a 12 = 1260814693154174651674375949112438915857726560817969332201544779489955296960096848762518300308347094249519673510943729712350933607620901090471818308015434813796707584393135236045643567450170351550978058675093857262798111667058822948295203251185454211139068420505282175759734181142418283791973001310152444717157933207834099897145652139318689613582614872736369383002652091795589541251834398131887323462566742764477580510953794818437262067066523325191029879029521513468083115668724304405675518239295355827097149770082234620 := by
  have h2 : coeff 11 (d⁄dX F) = coeff 11 (F * d⁄dX (logSeries 2 3)) := by rw [deriv_F]
  rw [coeff_derivative, coeff_mul] at h2
  have hanti : Finset.HasAntidiagonal.antidiagonal (11:ℕ) = ({(0,11),(1,10),(2,9),(3,8),(4,7),(5,6),(6,5),(7,4),(8,3),(9,2),(10,1),(11,0)} : Finset (ℕ×ℕ)) := by decide
  rw [hanti] at h2
  simp at h2
  have hL0 : coeff 0 (d⁄dX (logSeries 2 3)) = 2 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL1 : coeff 1 (d⁄dX (logSeries 2 3)) = 256 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL2 : coeff 2 (d⁄dX (logSeries 2 3)) = 134217728 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL3 : coeff 3 (d⁄dX (logSeries 2 3)) = 18446744073709551616 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL4 : coeff 4 (d⁄dX (logSeries 2 3)) = 42535295865117307932921825928971026432 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL5 : coeff 5 (d⁄dX (logSeries 2 3)) = 105312291668557186697918027683670432318895095400549111254310977536 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL6 : coeff 6 (d⁄dX (logSeries 2 3)) = 17917957937422433684459538244547554224973163977877196279199912807710334969441287563047019946172856926208 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL7 : coeff 7 (d⁄dX (logSeries 2 3)) = 13407807929942597099574024998205846127479365820592393377723561443721764030073546976801874298166903427690031858186486050853753882811946569946433649006084096 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL8 : coeff 8 (d⁄dX (logSeries 2 3)) = 2824013958708217496949108842204627863351353911851577524683401930862693830361198499905873920995229996970897865498283996578123296865878390947626553088486946106430796091482716120572632072492703527723757359478834530365734912 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL9 : coeff 9 (d⁄dX (logSeries 2 3)) = 10715086071862673209484250490600018105614048117055336074437503883703510511249361224931983788156958581275946729175531468251871452856923140435984577574698574803934567774824230985421074605062371141877954182153046474983581941267398767559165543946077062914571196477686542167660429831652624386837205668069376 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL10 : coeff 10 (d⁄dX (logSeries 2 3)) = 46873159553587976341932035982459227365230873389012313732317587060800292406374274351641271688192726096903468215568615780026064419032555791696385323107749420708041489721165324033755588141366099592455573779080741542959920946734645413998127825084237271567303555308766878018954867729834034916722098200908497256002001208966748156777799481586848976036295451143298119249494880527435040917789084582051628187648 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL11 : coeff 11 (d⁄dX (logSeries 2 3)) = 15129776317850095820092511389349266990292718729815631986418537353879463563521162185150219603700165130994236082131324756445942491538167955612355559370819630786874949073054392871127532858565042604704229027792897149278536911570984376289178239414281093587086254280625511423417734560103547720775941236898584297864754056409689723511538383397266829071642966529789271374337767970717302376007449935423628987375161285038699647338790955261847896303406764539379637294632424461577413789356619528237622525126579905139518845267220627456 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hF0' : constantCoeff F = 1 := by
    rw [← coeff_zero_eq_constantCoeff]
    exact a_zero
  have hL0' : constantCoeff (d⁄dX (logSeries 2 3)) = 2 := by
    rw [← coeff_zero_eq_constantCoeff]
    have : coeff 0 (d⁄dX (logSeries 2 3)) = 2 := by
      rw [coeff_derivative, coeff_L_one]
      norm_num
    exact this
  have hF1 : coeff 1 F = 2 := a_one
  have hF2 : coeff 2 F = 130 := a_two
  have hF3 : coeff 3 F = 44739500 := a_three
  have hF4 : coeff 4 F = 4611686018516874838 := a_four
  have hF5 : coeff 5 F = 8507059173023461595807737228465099196 := a_five
  have hF6 : coeff 6 F = 17552048611426197782986337964292523732529439672780432120964458900 := a_six
  have hF7 : coeff 7 F = 2559708276774633383494219749221079175031270379776737578308817363816236641757833871589491080504521055640 := a_seven
  have hF8 : coeff 8 F = 1675975991242824637446753124775730765934920727574054291631998729731987492198691814258586561369747521637331256567219118579003587648582178525120556012431846 := a_eight
  have hF9 : coeff 9 F = 313779328745357499661012093578291984816817101316841947187044658988095710911507704819990608582354794528636270954957764059631681826145672028044291383999259744612782064882591661273154336737609789845068834224737289203165292 := a_nine
  have hF10 : coeff 10 F = 1071508607186267320948425049060001810561404811705533607443750388370351051124936123120757036306410857449618860074137116458821347919376208417687775944834254200004770735754533984993773025578790812952922161231509894567421777959899010796650401094223188316393121682501499018745536158217358269344177244472700 := a_ten
  have hF11 : coeff 11 F = 4261196323053452394721094180223566124111897580819301248392507914618208400579479486512842880744793283679696143060590621899219590759326874913390107329953525860959093988080768071122793790560958127180815257587032971515221740846065889383046750812496520540157137003798599743049165186410239739272778047184831938196979377141063698250456207791228854814424431936011182173731471994358949535495246534171938023400 := a_eleven
  rw [hF0', hL0', hL1, hL2, hL3, hL4, hL5, hL6, hL7, hL8, hL9, hL10, hL11, hF1, hF2, hF3, hF4, hF5, hF6, hF7, hF8, hF9, hF10, hF11] at h2
  norm_num at h2
  rw [a]
  linarith



lemma a_thirteen : a 13 = 1774014321170889705630887767713199202298156424679290595129532712113666223411152583386306895492054434354265033090740962112116904854279157682471828558869805393169888657082636124108633835320061691379940271079750835611929207385292862860951552162439587701497575730863306702756318687208599833607232609634796160148827615789732103974631116552542240341922280614968718192324110450536987070443096748074419709901980150465775913684814941150536158888152092532125864778149420162176942263445614796693423621181672385141161889993721516138707262406939711840498121386067495379706933544207247689993218488530876707676048654724145138222318238246428041033180452347981676861207909268440 := by
  have h2 : coeff 12 (d⁄dX F) = coeff 12 (F * d⁄dX (logSeries 2 3)) := by rw [deriv_F]
  rw [coeff_derivative, coeff_mul] at h2
  have hanti : Finset.HasAntidiagonal.antidiagonal (12:ℕ) = ({(0,12),(1,11),(2,10),(3,9),(4,8),(5,7),(6,6),(7,5),(8,4),(9,3),(10,2),(11,1),(12,0)} : Finset (ℕ×ℕ)) := by decide
  rw [hanti] at h2
  simp at h2
  have hL0 : coeff 0 (d⁄dX (logSeries 2 3)) = 2 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL1 : coeff 1 (d⁄dX (logSeries 2 3)) = 256 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL2 : coeff 2 (d⁄dX (logSeries 2 3)) = 134217728 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL3 : coeff 3 (d⁄dX (logSeries 2 3)) = 18446744073709551616 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL4 : coeff 4 (d⁄dX (logSeries 2 3)) = 42535295865117307932921825928971026432 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL5 : coeff 5 (d⁄dX (logSeries 2 3)) = 105312291668557186697918027683670432318895095400549111254310977536 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL6 : coeff 6 (d⁄dX (logSeries 2 3)) = 17917957937422433684459538244547554224973163977877196279199912807710334969441287563047019946172856926208 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL7 : coeff 7 (d⁄dX (logSeries 2 3)) = 13407807929942597099574024998205846127479365820592393377723561443721764030073546976801874298166903427690031858186486050853753882811946569946433649006084096 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL8 : coeff 8 (d⁄dX (logSeries 2 3)) = 2824013958708217496949108842204627863351353911851577524683401930862693830361198499905873920995229996970897865498283996578123296865878390947626553088486946106430796091482716120572632072492703527723757359478834530365734912 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL9 : coeff 9 (d⁄dX (logSeries 2 3)) = 10715086071862673209484250490600018105614048117055336074437503883703510511249361224931983788156958581275946729175531468251871452856923140435984577574698574803934567774824230985421074605062371141877954182153046474983581941267398767559165543946077062914571196477686542167660429831652624386837205668069376 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL10 : coeff 10 (d⁄dX (logSeries 2 3)) = 46873159553587976341932035982459227365230873389012313732317587060800292406374274351641271688192726096903468215568615780026064419032555791696385323107749420708041489721165324033755588141366099592455573779080741542959920946734645413998127825084237271567303555308766878018954867729834034916722098200908497256002001208966748156777799481586848976036295451143298119249494880527435040917789084582051628187648 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL11 : coeff 11 (d⁄dX (logSeries 2 3)) = 15129776317850095820092511389349266990292718729815631986418537353879463563521162185150219603700165130994236082131324756445942491538167955612355559370819630786874949073054392871127532858565042604704229027792897149278536911570984376289178239414281093587086254280625511423417734560103547720775941236898584297864754056409689723511538383397266829071642966529789271374337767970717302376007449935423628987375161285038699647338790955261847896303406764539379637294632424461577413789356619528237622525126579905139518845267220627456 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hL12 : coeff 12 (d⁄dX (logSeries 2 3)) = 23062186175221566173201540980271589629876033520830777736683925257477660904344983584021989641396707646605445430179632507457519763105629049872100990083285461570265018767397346201599938968579534785301983359770022025234117177940981741384353153661227128608183947521722023284872444482806378293679421308798347447358522044262402654771874725893536296011400569045165990190183183470400569380753413432025514820917139154260163858038041210273551256903494950211216439052322825737071553256598698095276097250187348127663670226366045699095450367762632579257847508116446680357427343383727697972338030665237697460592152898461760101915781076092406461570059529151269537804651354652672 := by
    rw [coeff_derivative]
    unfold logSeries
    rw [coeff_mk]
    norm_num
  have hF0' : constantCoeff F = 1 := by
    rw [← coeff_zero_eq_constantCoeff]
    exact a_zero
  have hL0' : constantCoeff (d⁄dX (logSeries 2 3)) = 2 := by
    rw [← coeff_zero_eq_constantCoeff]
    have : coeff 0 (d⁄dX (logSeries 2 3)) = 2 := by
      rw [coeff_derivative, coeff_L_one]
      norm_num
    exact this
  have hF1 : coeff 1 F = 2 := a_one
  have hF2 : coeff 2 F = 130 := a_two
  have hF3 : coeff 3 F = 44739500 := a_three
  have hF4 : coeff 4 F = 4611686018516874838 := a_four
  have hF5 : coeff 5 F = 8507059173023461595807737228465099196 := a_five
  have hF6 : coeff 6 F = 17552048611426197782986337964292523732529439672780432120964458900 := a_six
  have hF7 : coeff 7 F = 2559708276774633383494219749221079175031270379776737578308817363816236641757833871589491080504521055640 := a_seven
  have hF8 : coeff 8 F = 1675975991242824637446753124775730765934920727574054291631998729731987492198691814258586561369747521637331256567219118579003587648582178525120556012431846 := a_eight
  have hF9 : coeff 9 F = 313779328745357499661012093578291984816817101316841947187044658988095710911507704819990608582354794528636270954957764059631681826145672028044291383999259744612782064882591661273154336737609789845068834224737289203165292 := a_nine
  have hF10 : coeff 10 F = 1071508607186267320948425049060001810561404811705533607443750388370351051124936123120757036306410857449618860074137116458821347919376208417687775944834254200004770735754533984993773025578790812952922161231509894567421777959899010796650401094223188316393121682501499018745536158217358269344177244472700 := a_ten
  have hF11 : coeff 11 F = 4261196323053452394721094180223566124111897580819301248392507914618208400579479486512842880744793283679696143060590621899219590759326874913390107329953525860959093988080768071122793790560958127180815257587032971515221740846065889383046750812496520540157137003798599743049165186410239739272778047184831938196979377141063698250456207791228854814424431936011182173731471994358949535495246534171938023400 := a_eleven
  have hF12 : coeff 12 F = 1260814693154174651674375949112438915857726560817969332201544779489955296960096848762518300308347094249519673510943729712350933607620901090471818308015434813796707584393135236045643567450170351550978058675093857262798111667058822948295203251185454211139068420505282175759734181142418283791973001310152444717157933207834099897145652139318689613582614872736369383002652091795589541251834398131887323462566742764477580510953794818437262067066523325191029879029521513468083115668724304405675518239295355827097149770082234620 := a_twelve
  rw [hF0', hL0', hL1, hL2, hL3, hL4, hL5, hL6, hL7, hL8, hL9, hL10, hL11, hL12, hF1, hF2, hF3, hF4, hF5, hF6, hF7, hF8, hF9, hF10, hF11, hF12] at h2
  norm_num at h2
  rw [a]
  linarith

end OeisA158110
