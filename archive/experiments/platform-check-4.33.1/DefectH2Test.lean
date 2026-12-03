import OMAReductions.R_mo_181683_R2

theorem h2_test (d : ℤ) (hd : 2 ≤ d)
    (hbound : 2*d < 11*(2:ℤ)^2)
    (ha : 3*d+2 ∣ (2:ℤ)^4-81)
    (hb : 2*d+2 ∣ (2:ℤ)^4-16) :
    ¬ (4*(3*d+2)^2*(2*d+2) ∣ d^4-1) := by
  have dup : d ≤ 21 := by norm_num at hbound; omega
  interval_cases d <;> norm_num at *

#print axioms h2_test
