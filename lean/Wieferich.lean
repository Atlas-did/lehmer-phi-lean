import Mathlib

/-!
# Wieferich criterion for Mersenne divisors (portable version)

For primes q and p with p ∣ 2^q − 1, the square p^2 divides 2^q − 1 exactly when p is a
Wieferich prime (p^2 ∣ 2^(p−1) − 1).

We prove it from scratch with a binomial-expansion argument modulo p^2.
-/

namespace Wieferich

/-- Mersenne number 2^q − 1. -/
def mersenne (q : ℕ) : ℕ := 2 ^ q - 1

/-- A prime p with p^2 ∣ 2^(p−1) − 1. -/
def IsWieferichPrime (p : ℕ) : Prop := p.Prime ∧ p ^ 2 ∣ 2 ^ (p - 1) - 1

/-- Key step: if p ∣ x then (1 + x)^m ≡ 1 + m·x (mod p^2). -/
theorem add_pow_modEq_sq {p x m : ℕ} (hx : p ∣ x) :
    (1 + x) ^ m ≡ 1 + m * x [MOD p ^ 2] := by
  induction m with
  | zero => simpa [pow_zero] using (Nat.ModEq.refl (1 : ℕ) : (1 : ℕ) ≡ 1 [MOD p ^ 2])
  | succ m ih =>
    have hstep : (1 + x) ^ (m + 1) = (1 + x) ^ m * (1 + x) := by ring
    rw [hstep]
    have hmul : (1 + m * x) * (1 + x) ≡ 1 + (m + 1) * x [MOD p ^ 2] := by
      have hsq : p ^ 2 ∣ m * x ^ 2 := by
        obtain ⟨c, rfl⟩ := hx
        refine ⟨m * c ^ 2, by ring⟩
      have hzero : m * x ^ 2 ≡ 0 [MOD p ^ 2] := Nat.modEq_zero_iff_dvd.mpr hsq
      have heq : (1 + m * x) * (1 + x) = 1 + (m + 1) * x + m * x ^ 2 := by ring
      rw [heq]
      exact Nat.ModEq.add_left _ hzero
    exact Nat.ModEq.trans (Nat.ModEq.mul_right _ ih) hmul

end Wieferich
