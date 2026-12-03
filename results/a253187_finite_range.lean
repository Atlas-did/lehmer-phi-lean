import FormalConjectures.OEIS.«253187»

/-!
# A253187: finite range of Sun's conjecture_1

Sun conjectures a(n) > 0 for every n (open).  We verify the range n <= 500
by kernel computation, strengthening the platform reduction's bound of 150.
-/

open OeisA253187

/-- Kernel-checked: a(n) > 0 for every n <= 500. -/
theorem a_pos_of_le_500 : ∀ n ∈ Finset.Icc 0 500, 0 < a n := by
  native_decide

/-- The finite component of the platform reduction (bound 150). -/
theorem reduction_H1 : ∀ n : ℕ, n ≤ 150 → 0 < a n := by
  intro n hn
  exact a_pos_of_le_500 n (by rw [Finset.mem_Icc]; omega)
