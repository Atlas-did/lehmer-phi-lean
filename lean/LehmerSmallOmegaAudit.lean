import LehmerSmallOmega
example : 2 * (0 : ℕ).totient = 0 - 1 := by norm_num
example : 2 * (1 : ℕ).totient ≠ 1 - 1 := by norm_num
#print axioms totient_ne_of_small_omega
#print axioms six_le_prime_factors_card_of_two_totient_eq
#print axioms a037225_small_omega
#check totient_ne_of_small_omega
#check six_le_prime_factors_card_of_two_totient_eq
#check a037225_small_omega
