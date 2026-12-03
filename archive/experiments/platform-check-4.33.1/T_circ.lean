import OMAReductions.R_oeis_a204844_R1

example : OMA.S_oeis_a204844.IsCircularPrime 999331 := by
  intro i hi
  have h6 : (Nat.digits 10 999331).length = 6 := by decide
  rw [h6] at hi
  interval_cases i <;> norm_num
