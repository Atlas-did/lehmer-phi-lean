import OMAReductions.R_oeis_a168253_R1

/-- A168253: good 1 5, since 5 is prime and (5-5)/(11-5) = 0 has denominator 1. -/
theorem OMA.solution : OMA.R_oeis_a168253_R1.H1 := by
  unfold OMA.R_oeis_a168253_R1.H1 OMA.S_oeis_a168253.good
  decide
