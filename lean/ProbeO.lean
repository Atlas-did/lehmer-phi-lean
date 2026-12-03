import Mathlib
example : (∏ x ∈ ({5,7,11,13,17,19,23} : Finset ℕ), x) = 37182145 := by norm_num [Finset.prod_insert]
example : (∏ x ∈ ({5,7,11,13,17,19,23} : Finset ℕ), (x - 1)) = 18247680 := by norm_num [Finset.prod_insert]
example (h : 2 * 18247680 = 37182145 - 1) : False := by norm_num at h