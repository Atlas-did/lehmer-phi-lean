import OMAReductions.R_oeis_a099501_R1
open Finset
example : ∃ S : Finset ℕ, S.Nonempty ∧ S ⊆ Finset.Icc (3 ^ 2 + 1) ((3 + 1) ^ 2 - 1) ∧
    S.card ≤ 3 ∧ ∃ m : ℕ, ∏ x ∈ S, x = 2 * m ^ 2 := by
  refine ⟨({10, 12, 15} : Finset ℕ), by simp, ?_, by simp, 30, ?_⟩
  · intro x hx
    simp at hx ⊢
    rcases hx with rfl | rfl | rfl <;> norm_num
  · norm_num
