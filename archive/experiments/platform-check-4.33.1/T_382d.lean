import OMAReductions.R_Erdos382_erdos_382_parts_ii_R1_H2_R1
example : Nat.maxPrimeFac 436502026483 = 76493 := by
  rw [show (436502026483:ℕ) = 193 * 29567 * 76493 by norm_num]
  repeat rw [Nat.maxPrimeFac_mul (by norm_num) (by norm_num)]
  rw [Nat.Prime.maxPrimeFac_eq_self (by norm_num : Nat.Prime 193),
      Nat.Prime.maxPrimeFac_eq_self (by norm_num : Nat.Prime 29567),
      Nat.Prime.maxPrimeFac_eq_self (by norm_num : Nat.Prime 76493)]
  norm_num
example : Nat.maxPrimeFac 436502026485 = 132137 := by
  rw [show (436502026485:ℕ) = 3^2 * 5 * 7 * 10487 * 132137 by norm_num]
  repeat rw [Nat.maxPrimeFac_mul (by norm_num) (by norm_num)]
  rw [Nat.maxPrimeFac_pow (by norm_num) ]
  rw [Nat.Prime.maxPrimeFac_eq_self (by norm_num : Nat.Prime 3),
      Nat.Prime.maxPrimeFac_eq_self (by norm_num : Nat.Prime 5),
      Nat.Prime.maxPrimeFac_eq_self (by norm_num : Nat.Prime 7),
      Nat.Prime.maxPrimeFac_eq_self (by norm_num : Nat.Prime 10487),
      Nat.Prime.maxPrimeFac_eq_self (by norm_num : Nat.Prime 132137)]
  norm_num
