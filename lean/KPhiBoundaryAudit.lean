import Mathlib
example : 2 * (0 : ℕ).totient = 0 - 1 := by norm_num
example : 1 * (3 : ℕ).totient = 3 - 1 := by
  rw [Nat.totient_prime (by norm_num : Nat.Prime 3)]
example : (3 : ℕ).totient ∣ 3 - 1 := by
  simpa only [Nat.totient_prime (by norm_num : Nat.Prime 3)] using (dvd_refl (3 - 1 : ℕ))
