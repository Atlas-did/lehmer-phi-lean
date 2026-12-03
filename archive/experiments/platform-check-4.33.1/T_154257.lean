import OMAReductions.R_oeis_a154257_R1
example : ∃ p s t : ℕ, p.Prime ∧ Odd p ∧ 1 < s ∧ 1 < t ∧
    (Odd (Nat.fib s) ∨ Odd (Nat.fib t)) ∧ p + Nat.fib s + Nat.fib t = 5 := by
  exact ⟨3, 2, 2, by norm_num, by norm_num, by norm_num, by norm_num, by decide, by decide⟩
