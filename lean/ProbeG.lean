import Mathlib
example (S : Finset ℕ) (k : ℕ) (h : S.card = k + 1) : 0 < S.card := by omega
example (S : Finset ℕ) (k : ℕ) (h : S.card = k + 1) : S.Nonempty := Finset.card_pos.mp (by omega)