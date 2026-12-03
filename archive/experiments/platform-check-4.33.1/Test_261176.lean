import OMAReductions.R_oeis_a261176_R1

example : ∃ f : Fin 2 × Fin 2 → ℕ, Function.Injective f ∧
    (∀ p, 1 ≤ f p ∧ f p ≤ 2 ^ 2) ∧ OMA.S_oeis_a261176.cost 2 f ≤ 9 := by
  refine ⟨fun p => (![1, 2, 3, 4] : Fin 4 → ℕ) ⟨p.1.val * 2 + p.2.val, by omega⟩, ?_, ?_, ?_⟩
  · decide
  · intro p
    fin_cases p <;> simp <;> norm_num
  · decide
