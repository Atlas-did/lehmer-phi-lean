import OMAReductions.R_Erdos382_erdos_382_parts_ii_R1_H2_R1

/-! Erdos 382 (ii): the pair (436502026483, 436502026495) has gap 12. -/

theorem OMA.solution : OMA.R_Erdos382_erdos_382_parts_ii_R1_H2_R1.H1 := by
  unfold OMA.R_Erdos382_erdos_382_parts_ii_R1_H2_R1.H1
  intro k h9 h12
  refine ⟨436502026483, 436502026495, ?_, ?_⟩
  · unfold Erdos382.LargestPrimeRepeated
    refine ⟨by norm_num, by norm_num, by norm_num, ?_⟩
    have hP : (∏ m ∈ Finset.Icc 436502026483 436502026495, m) = 436502026483 * 436502026484 * 436502026485 * 436502026486 * 436502026487 * 436502026488 * 436502026489 * 436502026490 * 436502026491 * 436502026492 * 436502026493 * 436502026494 * 436502026495 := by decide
    rw [hP]
    have hmax : Nat.maxPrimeFac (436502026483 * 436502026484 * 436502026485 * 436502026486 * 436502026487 * 436502026488 * 436502026489 * 436502026490 * 436502026491 * 436502026492 * 436502026493 * 436502026494 * 436502026495) = 660683 := by
      repeat rw [Nat.maxPrimeFac_mul (by norm_num) (by norm_num)]
      have h1 : Nat.maxPrimeFac 436502026483 = 76493 := by decide +kernel
      have h2 : Nat.maxPrimeFac 436502026484 = 53441 := by decide +kernel
      have h3 : Nat.maxPrimeFac 436502026485 = 132137 := by decide +kernel
      have h4 : Nat.maxPrimeFac 436502026486 = 278413 := by decide +kernel
      have h5 : Nat.maxPrimeFac 436502026487 = 19289 := by decide +kernel
      have h6 : Nat.maxPrimeFac 436502026488 = 55057 := by decide +kernel
      have h7 : Nat.maxPrimeFac 436502026489 = 660683 := by decide +kernel
      have h8 : Nat.maxPrimeFac 436502026490 = 614333 := by decide +kernel
      have h9' : Nat.maxPrimeFac 436502026491 = 73483 := by decide +kernel
      have h10 : Nat.maxPrimeFac 436502026492 = 43177 := by decide +kernel
      have h11 : Nat.maxPrimeFac 436502026493 = 3049 := by decide +kernel
      have h12' : Nat.maxPrimeFac 436502026494 = 273929 := by decide +kernel
      have h13 : Nat.maxPrimeFac 436502026495 = 171553 := by decide +kernel
      rw [h1, h2, h3, h4, h5, h6, h7, h8, h9', h10, h11, h12', h13]
      norm_num
    rw [hmax]
    exact ⟨47844847145601087723709917886798244766567282974588792943546545085613021698271592480412619696144292929407043625086958348601395495621057664000, by decide⟩
  · interval_cases k <;> norm_num
