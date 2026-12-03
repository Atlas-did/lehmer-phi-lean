import Mathlib

set_option maxRecDepth 100000
set_option maxHeartbeats 4000000

example : ∀ n : ℕ, 0 < n → n ≤ 100 →
    2 ≤ ((Finset.Ioo (n ^ 2) ((n + 1) ^ 2)).filter Nat.Prime).card := by
  intro n h0 h100
  interval_cases n <;> decide
