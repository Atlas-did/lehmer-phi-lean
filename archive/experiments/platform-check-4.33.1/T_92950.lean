import OMAReductions.R_oeis_a092950_R1
example : ∃ j : ℕ, j ≤ 2 * (2 - 1) ∧ Nat.Prime (OMA.S_oeis_a092950.seqVal 2 j) := by
  exact ⟨1, by norm_num, by norm_num [OMA.S_oeis_a092950.seqVal]⟩
