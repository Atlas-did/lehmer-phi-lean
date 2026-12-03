import OMAReductions.R_oeis_a154940_R1
import OMAReductions.R_oeis_a059965_R1
import OMAReductions.R_oeis_a005843_R2
example : ∃ p s t : ℕ, p.Prime ∧ Odd p ∧ p + OMA.S_oeis_a154940.lucas s + catalan t = 5 := by
  exact ⟨3, 0, 0, by norm_num, by norm_num, by decide⟩
example : ∃ p q r : ℕ, p.Prime ∧ q.Prime ∧ r.Prime ∧ p + q + r = 6 := by
  exact ⟨2, 2, 2, by norm_num, by norm_num, by norm_num, by norm_num⟩
example : ∃ p ∈ Finset.range (2 * 3 + 1), ∃ q ∈ Finset.range (2 * 3 + 1),
    p.Prime ∧ q.Prime ∧ p + q = 2 * 3 := by
  exact ⟨3, by decide, 3, by decide, by norm_num, by norm_num, by norm_num⟩
