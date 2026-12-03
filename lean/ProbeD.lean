import Mathlib
#check @div_le_div_iff
#check @div_le_div_iff_of_pos
#check @div_le_div_iff_of_neg
example (k : ℕ) (hk : k = 0) : (([(5/4 : ℚ), 7/6, 11/10, 13/12, 17/16, 19/18].take (k+1)).prod) = (([(5/4 : ℚ), 7/6, 11/10, 13/12, 17/16, 19/18].take k).prod) * ([(5/4 : ℚ), 7/6, 11/10, 13/12, 17/16, 19/18][k]) := by subst k; norm_num
example : (([(5/4 : ℚ), 7/6, 11/10, 13/12, 17/16, 19/18].take 6).prod) < 2 := by norm_num