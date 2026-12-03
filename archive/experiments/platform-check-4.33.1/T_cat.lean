import Mathlib
#print Nat.catalan
#check @Nat.catalan
#check @Nat.catalan_eq_choose
#check @Nat.catalan_succ
#check @Nat.catalan_zero
example : Nat.catalan 3 = 5 := by norm_num [Nat.catalan]
