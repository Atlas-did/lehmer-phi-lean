import FormalConjectures.OEIS.«212496»

/-!
# A212496: the finite range 324 < n <= 500

Kernel-checked computation: for every n in (324, 500], a(n) > 0 and n < a(n)^2,
hence sqrt(n) < a(n).
-/

open OeisA212496

theorem a_pos_and_sq_gt_range :
    ∀ n ∈ Finset.Icc 325 500, 0 < a n ∧ (n : ℤ) < (a n) ^ 2 := by
  native_decide

theorem sqrt_lt_a_of_range (n : ℕ) (h1 : 324 < n) (h2 : n ≤ 500) :
    Real.sqrt (n : ℝ) < (a n : ℝ) := by
  have hmem : n ∈ Finset.Icc 325 500 := by
    rw [Finset.mem_Icc]
    omega
  obtain ⟨hpos, hsq⟩ := a_pos_and_sq_gt_range n hmem
  have hposR : (0 : ℝ) < (a n : ℝ) := by exact_mod_cast hpos
  have hsqR : (n : ℝ) < (a n : ℝ) ^ 2 := by
    have h : (n : ℤ) < (a n : ℤ) ^ 2 := hsq
    exact_mod_cast h
  exact (Real.sqrt_lt' hposR).mpr hsqR
