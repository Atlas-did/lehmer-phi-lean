import OMAReductions.R_Erdos382_erdos_382_parts_ii_R1_H2_R1
example : Nat.maxPrimeFac (436502026483 * 436502026484) = 76493 := by
  rw [Nat.maxPrimeFac_mul (by norm_num) (by norm_num)]
  have h1 : Nat.maxPrimeFac 436502026483 = 76493 := by decide +kernel
  have h2 : Nat.maxPrimeFac 436502026484 = 53441 := by decide +kernel
  rw [h1, h2]
  norm_num
