import OMAReductions.R_oeis_a154940_R1
example : catalan 2 = 2 := by rw [catalan_eq_centralBinom_div]; decide
example : 7 + OMA.S_oeis_a154940.lucas 3 + catalan 2 = 12 := by
  rw [catalan_eq_centralBinom_div]
  decide
