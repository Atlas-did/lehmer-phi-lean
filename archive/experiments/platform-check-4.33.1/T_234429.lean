import OMAReductions.R_oeis_a234429_R1_H1_R1
example : ∃ p : ℕ, p.Prime ∧ OMA.S_oeis_a234429.digitSum (p ^ 2) = 10 := by
  exact ⟨19, by norm_num, by decide⟩
