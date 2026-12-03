import OMAReductions.R_Erdos853_erdos_853_parts_i_R1_H2_R1
example : ∃ p : ℕ, p.Prime ∧ (p + 2 * 37).Prime ∧
    ∀ m : ℕ, p < m → m < p + 2 * 37 → ¬ m.Prime := by
  refine ⟨404597, by norm_num, by norm_num, ?_⟩
  intro m h1 h2
  interval_cases m <;> norm_num
