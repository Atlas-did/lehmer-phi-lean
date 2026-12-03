import OMAReductions.R_oeis_a154940_R1
example : catalan 2 = 2 := by norm_num [catalan_eq_centralBinom_div]
example : ∃ p s t : ℕ, p.Prime ∧ Odd p ∧ p + OMA.S_oeis_a154940.lucas s + catalan t = 12 := by
  exact ⟨7, 3, 2, by norm_num, by norm_num, by norm_num [OMA.S_oeis_a154940.lucas, catalan_eq_centralBinom_div]⟩
