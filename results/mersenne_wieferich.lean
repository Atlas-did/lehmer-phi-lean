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

/-- 2^q − 1 is odd for q ≥ 1. -/
theorem odd_two_pow_sub_one {q : ℕ} (hq : 0 < q) : Odd (2 ^ q - 1) := by
  have h2 : 2 ∣ 2 ^ q := by
    obtain ⟨n, rfl⟩ : ∃ n, q = n + 1 := ⟨q - 1, by omega⟩
    exact ⟨2 ^ n, by rw [pow_succ]; ring⟩
  obtain ⟨c, hc⟩ := h2
  have hge : 2 ≤ 2 ^ q := by
    obtain ⟨n, rfl⟩ : ∃ n, q = n + 1 := ⟨q - 1, by omega⟩
    calc 2 = 2 ^ 1 := by norm_num
      _ ≤ 2 ^ (n + 1) := Nat.pow_le_pow_right (by norm_num) (by omega)
  exact ⟨c - 1, by omega⟩

/-- Forward direction: if p² divides the Mersenne number 2^q − 1 (q prime),
then p is a Wieferich prime. -/
theorem sq_dvd_mersenne_imp_wieferich {q p : ℕ} (hq : q.Prime) (hp : p.Prime)
    (hdvd : p ∣ mersenne q) (hsq : p ^ 2 ∣ mersenne q) : IsWieferichPrime p := by
  have hqpos : 0 < q := hq.pos
  simp only [mersenne] at hdvd hsq
  have hp2 : p ≠ 2 := by
    intro h
    subst h
    exact (Nat.not_even_iff_odd.mpr (odd_two_pow_sub_one hqpos)) (even_iff_two_dvd.mpr hdvd)
  have hqd : q ∣ p - 1 := prime_dvd_sub_one_of_dvd_mersenne hq hp hp2 hdvd
  refine ⟨hp, ?_⟩
  have hZ : (2 : ZMod (p ^ 2)) ^ q = 1 := by
    have h0 : ((2 ^ q - 1 : ℕ) : ZMod (p ^ 2)) = 0 :=
      (ZMod.natCast_eq_zero_iff (2 ^ q - 1) (p ^ 2)).mpr hsq
    rw [Nat.cast_sub (Nat.one_le_pow q 2 (by norm_num))] at h0
    push_cast at h0
    exact sub_eq_zero.mp h0
  have hZ2 : (2 : ZMod (p ^ 2)) ^ (p - 1) = 1 := by
    obtain ⟨m, hm⟩ := hqd
    rw [hm, pow_mul, hZ, one_pow]
  have h0 : ((2 ^ (p - 1) - 1 : ℕ) : ZMod (p ^ 2)) = 0 := by
    rw [Nat.cast_sub (Nat.one_le_pow (p - 1) 2 (by norm_num))]
    push_cast
    rw [hZ2]
    ring
  exact (ZMod.natCast_eq_zero_iff (2 ^ (p - 1) - 1) (p ^ 2)).mp h0

/-- Reverse direction: a Wieferich prime dividing 2^q − 1 has its square dividing it too. -/
theorem isWieferichPrime_imp_sq_dvd_mersenne {q p : ℕ} (hq : q.Prime) (hp : p.Prime)
    (hdvd : p ∣ mersenne q) (hw : IsWieferichPrime p) : p ^ 2 ∣ mersenne q := by
  obtain ⟨-, hwp⟩ := hw
  simp only [mersenne] at hdvd ⊢
  have hp2 : p ≠ 2 := by
    intro h
    subst h
    exact (Nat.not_even_iff_odd.mpr (odd_two_pow_sub_one hq.pos)) (even_iff_two_dvd.mpr hdvd)
  have hqd : q ∣ p - 1 := prime_dvd_sub_one_of_dvd_mersenne hq hp hp2 hdvd
  obtain ⟨m, hm⟩ := hqd
  obtain ⟨k, hk⟩ := hdvd
  have hpk : (1 + p * k : ℕ) = 2 ^ q := by
    have h1 : 1 ≤ 2 ^ q := Nat.one_le_pow q 2 (by norm_num)
    omega
  have hcong := add_pow_modEq_sq (p := p) (x := p * k) (m := m) (dvd_mul_right p k)
  have hZcong : (((1 + p * k) ^ m : ℕ) : ZMod (p ^ 2))
      = (((1 + m * (p * k)) : ℕ) : ZMod (p ^ 2)) :=
    (ZMod.natCast_eq_natCast_iff _ _ _).mpr hcong
  have hZ_w : ((2 : ZMod (p ^ 2)) ^ (p - 1)) = 1 := by
    have h0 : ((2 ^ (p - 1) - 1 : ℕ) : ZMod (p ^ 2)) = 0 :=
      (ZMod.natCast_eq_zero_iff (2 ^ (p - 1) - 1) (p ^ 2)).mpr hwp
    rw [Nat.cast_sub (Nat.one_le_pow (p - 1) 2 (by norm_num))] at h0
    push_cast at h0
    exact sub_eq_zero.mp h0
  have hbase : ((1 + p * k : ℕ) : ZMod (p ^ 2)) = (2 : ZMod (p ^ 2)) ^ q := by
    rw [hpk]
    push_cast
    ring
  have hZ1 : (((1 + p * k : ℕ) : ZMod (p ^ 2)) ^ m) = 1 := by
    rw [hbase, ← pow_mul, ← hm]
    exact hZ_w
  have hZ2 : (((1 + m * (p * k)) : ℕ) : ZMod (p ^ 2)) = 1 := by
    rw [← hZcong, Nat.cast_pow]
    exact hZ1
  have hZ3 : ((m * (p * k) : ℕ) : ZMod (p ^ 2)) = 0 := by
    have hsplit : (((1 + m * (p * k)) : ℕ) : ZMod (p ^ 2))
        = (1 : ZMod (p ^ 2)) + ((m * (p * k) : ℕ) : ZMod (p ^ 2)) := by
      push_cast
      ring
    rw [hsplit] at hZ2
    have hzero : (1 : ZMod (p ^ 2)) + ((m * (p * k) : ℕ) : ZMod (p ^ 2)) = 1 + 0 := by
      rw [hZ2]
      ring
    exact add_left_cancel hzero
  have hdiv : p ^ 2 ∣ m * (p * k) := (ZMod.natCast_eq_zero_iff (m * (p * k)) (p ^ 2)).mp hZ3
  have heq : m * (p * k) = p * (m * k) := by ac_rfl
  rw [heq] at hdiv
  have hpmk : p ∣ m * k := by
    have h2 : p * p ∣ p * (m * k) := by simpa [pow_two] using hdiv
    exact (Nat.mul_dvd_mul_iff_left (show 0 < p from hp.pos)).mp h2
  have hmpos : 0 < m := by
    have hpne : p - 1 ≠ 0 := by
      have h2 : 1 < p := Nat.lt_of_lt_of_le Nat.one_lt_two hp.two_le
      exact Nat.pos_iff_ne_zero.mp (Nat.sub_pos_of_lt h2)
    have hqm : q * m = p - 1 := hm.symm
    rcases Nat.eq_zero_or_pos m with h0 | h0
    · rw [h0, mul_zero] at hqm
      exact absurd hqm.symm hpne
    · exact h0
  have hmlt : m < p := by
    have hq2 : 0 < q := hq.pos
    have h1 : m ≤ q * m := Nat.le_mul_of_pos_left m hq2
    have h2 : q * m = p - 1 := hm.symm
    omega
  have hcop : Nat.Coprime p m := by
    rw [hp.coprime_iff_not_dvd]
    intro hd
    have hle : p ≤ m := Nat.le_of_dvd hmpos hd
    omega
  have hpk_dvd : p ∣ k := hcop.dvd_of_dvd_mul_left hpmk
  obtain ⟨c, hc⟩ := hpk_dvd
  refine ⟨c, ?_⟩
  rw [hk, hc]
  ring
/-- Main theorem (the Mersenne/Wieferich warmup): for primes q and p with p dividing
2^q − 1, the square p^2 divides 2^q − 1 exactly when p is a Wieferich prime. -/
theorem sq_dvd_mersenne_iff_isWieferichPrime {q p : ℕ} (hq : q.Prime) (hp : p.Prime)
    (hdvd : p ∣ mersenne q) : p ^ 2 ∣ mersenne q ↔ IsWieferichPrime p :=
  ⟨fun h => sq_dvd_mersenne_imp_wieferich hq hp hdvd h,
   fun h => isWieferichPrime_imp_sq_dvd_mersenne hq hp hdvd h⟩

end Wieferich
