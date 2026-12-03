import Mathlib
#print Nat.centralBinom
example : Nat.centralBinom 2 = 6 := by norm_num [Nat.centralBinom]
example : catalan 2 = 2 := by rw [catalan_eq_centralBinom_div]; norm_num [Nat.centralBinom]
