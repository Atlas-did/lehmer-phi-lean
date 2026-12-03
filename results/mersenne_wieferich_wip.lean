import Mathlib

/-! Self-contained port: Mersenne divisors and the Wieferich criterion. -/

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

/-- If q is prime, p is an odd prime and p ∣ 2^q − 1, then q ∣ p − 1. -/
theorem prime_dvd_sub_one_of_dvd_mersenne {q p : ℕ} (hq : q.Prime) (hp : p.Prime)
    (hp2 : p ≠ 2) (hdvd : p ∣ 2 ^ q - 1) : q ∣ p - 1 := by
  haveI : Fact p.Prime := ⟨hp⟩
  have hq1 : (2 : ZMod p) ^ q = 1 := by
    have h : ((2 ^ q - 1 : ℕ) : ZMod p) = 0 := (ZMod.natCast_eq_zero_iff (2 ^ q - 1) p).mpr hdvd
    rw [Nat.cast_sub (Nat.one_le_pow q 2 (by norm_num))] at h
    push_cast at h
    exact sub_eq_zero.mp h
  have h2ne : (2 : ZMod p) ≠ 0 := by
    intro h
    have h2dvd : p ∣ 2 := (ZMod.natCast_eq_zero_iff 2 p).mp h
    have hp_le : p ≤ 2 := Nat.le_of_dvd (by norm_num) h2dvd
    have hp_ge : 2 ≤ p := hp.two_le
    exact hp2 (by omega)
  let u : (ZMod p)ˣ := Units.mk0 (2 : ZMod p) h2ne
  have hu : u ^ q = 1 := by
    apply Units.ext
    simpa [u] using hq1
  have hdvdq : orderOf u ∣ q := (orderOf_dvd_iff_pow_eq_one).mpr hu
  have hdvdcard : orderOf u ∣ p - 1 := by
    have := orderOf_dvd_card (x := u)
    rwa [ZMod.card_units] at this
  rcases hq.eq_one_or_self_of_dvd (orderOf u) hdvdq with h1 | hqeq
  · -- orderOf = 1 would force 2 = 1 mod p
    exfalso
    have hu1 : u = 1 := (orderOf_eq_one_iff).mp h1
    have hval : (2 : ZMod p) = 1 := by
      have := congrArg (fun v : (ZMod p)ˣ => (v : ZMod p)) hu1
      simpa [u] using this
    have hzero : ((1 : ℕ) : ZMod p) = 0 := by
      have hsub : (2 : ZMod p) - 1 = 0 := by rw [hval]; ring
      have hcast : ((1 : ℕ) : ZMod p) = (2 : ZMod p) - 1 := by
        push_cast
        ring
      rw [hcast]
      exact hsub
    have hp1 : p ∣ 1 := (ZMod.natCast_eq_zero_iff 1 p).mp hzero
    exact hp.not_dvd_one hp1
  · rw [hqeq] at hdvdcard
    exact hdvdcard

end Wieferich
