import Mathlib
import Lehmer3
import Structure

set_option maxHeartbeats 2000000

/-! General k: the equation k·φ(n) = n − 1 has no solution with at most three prime factors. -/

theorem k_totient_two_ne {k : ℕ} (hk : 2 ≤ k) {p q : ℕ} (hp : p.Prime) (hq : q.Prime)
    (hne : p ≠ q) : k * (p * q).totient ≠ p * q - 1 := by
  intro h
  have hcop : Nat.Coprime p q := (Nat.coprime_primes hp hq).mpr hne
  rw [Nat.totient_mul hcop, Nat.totient_prime hp, Nat.totient_prime hq] at h
  have hp1 : ((p - 1 : ℕ) : ℤ) = (p : ℤ) - 1 := by
    have := hp.two_le
    omega
  have hq1 : ((q - 1 : ℕ) : ℤ) = (q : ℤ) - 1 := by
    have := hq.two_le
    omega
  have hple : (1 : ℕ) ≤ p * q := by
    have h1 : 2 * 2 ≤ p * q := Nat.mul_le_mul hp.two_le hq.two_le
    omega
  have h1 : ((k * ((p - 1) * (q - 1)) : ℕ) : ℤ) = ((p * q - 1 : ℕ) : ℤ) := by
    exact_mod_cast h
  have hpq : ((p * q : ℕ) : ℤ) = (p : ℤ) * (q : ℤ) := by push_cast; ring
  rw [Nat.cast_sub hple, hpq] at h1
  push_cast at h1
  rw [hp1, hq1] at h1
  have key : (((k : ℤ) - 1) * ((p : ℤ) - 1) - 1) * (((k : ℤ) - 1) * ((q : ℤ) - 1) - 1) = 1 := by
    nlinarith [h1]
  have hkp : (1 : ℤ) ≤ (k : ℤ) - 1 := by
    have : (2 : ℤ) ≤ k := by exact_mod_cast hk
    linarith
  have hpp : (1 : ℤ) ≤ (p : ℤ) - 1 := by
    have : (2 : ℤ) ≤ p := by exact_mod_cast hp.two_le
    linarith
  have hqq : (1 : ℤ) ≤ (q : ℤ) - 1 := by
    have : (2 : ℤ) ≤ q := by exact_mod_cast hq.two_le
    linarith
  have ha : (0 : ℤ) ≤ ((k : ℤ) - 1) * ((p : ℤ) - 1) - 1 := by nlinarith
  have hb : (0 : ℤ) ≤ ((k : ℤ) - 1) * ((q : ℤ) - 1) - 1 := by nlinarith
  have ha1 : ((k : ℤ) - 1) * ((p : ℤ) - 1) - 1 = 1 :=
    Int.eq_one_of_mul_eq_one_right ha key
  have hb1 : ((k : ℤ) - 1) * ((q : ℤ) - 1) - 1 = 1 :=
    Int.eq_one_of_mul_eq_one_left hb key
  have heq : ((p : ℤ) - 1) = ((q : ℤ) - 1) := by
    have hkr : (k : ℤ) - 1 ≠ 0 := by linarith
    have hpv : ((k : ℤ) - 1) * ((p : ℤ) - 1) = 2 := by linarith
    have hqv : ((k : ℤ) - 1) * ((q : ℤ) - 1) = 2 := by linarith
    exact mul_left_cancel₀ hkr (by rw [hpv, hqv])
  have : p = q := by omega
  exact hne this

/-- For k >= 2 and n > 2, any solution of k*phi(n) = n - 1 has n odd. -/
theorem odd_of_k_totient_eq {n k : ℕ} (hk : 2 ≤ k) (hn : 2 < n)
    (h : k * n.totient = n - 1) : Odd n := by
  by_contra hodd
  have heven : Even n := Nat.not_odd_iff_even.mp hodd
  have h2n : 2 ∣ n := even_iff_two_dvd.mp heven
  have hphi : Even n.totient := Nat.totient_even hn
  have h2phi : 2 ∣ n.totient := even_iff_two_dvd.mp hphi
  have h2lhs : 2 ∣ k * n.totient := dvd_mul_of_dvd_right h2phi k
  have h2rhs : 2 ∣ n - 1 := by
    rw [← h]
    exact h2lhs
  have hone : 2 ∣ 1 := by
    have hsub := Nat.dvd_sub h2n h2rhs
    rwa [show n - (n - 1) = 1 by omega] at hsub
  omega

/-- Any solution of k*phi(n) = n - 1 is squarefree. -/
theorem squarefree_of_k_totient_eq {n k : ℕ} (hk : 1 ≤ k) (hn : 0 < n)
    (h : k * n.totient = n - 1) : Squarefree n := by
  rw [Nat.squarefree_iff_prime_squarefree]
  intro p hp hp2
  have hp2' : p ^ 2 ∣ n := by rwa [pow_two]
  have hpdvd_n : p ∣ n := by
    obtain ⟨a, ha⟩ := hp2
    exact ⟨a * p, by rw [ha]; ring⟩
  have hpdvd_phi : p ∣ n.totient := prime_dvd_totient_of_sq_dvd hp (by omega) hp2'
  have hpdvd_rhs : p ∣ n - 1 := by
    rw [← h]
    exact dvd_mul_of_dvd_right hpdvd_phi k
  have hone : p ∣ 1 := by
    have hsub := Nat.dvd_sub hpdvd_n hpdvd_rhs
    rwa [show n - (n - 1) = 1 by omega] at hsub
  exact hp.not_dvd_one hone

/-- For any k >= 2, three distinct primes never satisfy k*phi(pqr) = pqr - 1. -/
theorem k_totient_three_ne {k : ℕ} (hk : 2 ≤ k) {p q r : ℕ} (hp : p.Prime) (hq : q.Prime)
    (hr : r.Prime) (hpq : p ≠ q) (hpr : p ≠ r) (hqr : q ≠ r) :
    k * (p * q * r).totient ≠ p * q * r - 1 := by
  intro h
  have hn : 2 < p * q * r := by
    have h1 : 2 * 2 ≤ p * q := Nat.mul_le_mul hp.two_le hq.two_le
    have h2 : 2 * 2 * 2 ≤ p * q * r := Nat.mul_le_mul h1 hr.two_le
    omega
  have hoddn := odd_of_k_totient_eq hk hn h
  have hp2 : p ≠ 2 := by
    intro heq
    subst heq
    have heven : Even (2 * q * r) := ⟨q * r, by ring⟩
    exact (Nat.not_even_iff_odd.mpr hoddn) heven
  have hq2 : q ≠ 2 := by
    intro heq
    subst heq
    have heven : Even (p * 2 * r) := ⟨p * r, by ring⟩
    exact (Nat.not_even_iff_odd.mpr hoddn) heven
  have hr2 : r ≠ 2 := by
    intro heq
    subst heq
    have heven : Even (p * q * 2) := ⟨p * q, by ring⟩
    exact (Nat.not_even_iff_odd.mpr hoddn) heven
  have hp3 : 3 ≤ p := by have := hp.two_le; omega
  have hq3 : 3 ≤ q := by have := hq.two_le; omega
  -- totient decomposition
  have hcop1 : Nat.Coprime p q := (Nat.coprime_primes hp hq).mpr hpq
  have hcop2 : Nat.Coprime p r := (Nat.coprime_primes hp hr).mpr hpr
  have hcop3 : Nat.Coprime q r := (Nat.coprime_primes hq hr).mpr hqr
  have hmul : Nat.Coprime (p * q) r := hcop2.mul_left hcop3
  have h0 := h
  rw [Nat.totient_mul hmul, Nat.totient_mul hcop1, Nat.totient_prime hp,
    Nat.totient_prime hq, Nat.totient_prime hr] at h
  -- cast to integers
  have hp1 : ((p - 1 : ℕ) : ℤ) = (p : ℤ) - 1 := by
    have := hp.two_le
    omega
  have hq1 : ((q - 1 : ℕ) : ℤ) = (q : ℤ) - 1 := by
    have := hq.two_le
    omega
  have hr1 : ((r - 1 : ℕ) : ℤ) = (r : ℤ) - 1 := by
    have := hr.two_le
    omega
  have hple : (1 : ℕ) ≤ p * q * r := by
    have h1 : 2 * 2 ≤ p * q := Nat.mul_le_mul hp.two_le hq.two_le
    have h2 : 2 * 2 * 2 ≤ p * q * r := Nat.mul_le_mul h1 hr.two_le
    omega
  have hpqr : ((p * q * r : ℕ) : ℤ) = (p : ℤ) * (q : ℤ) * (r : ℤ) := by
    push_cast
    ring
  have hZ : (k : ℤ) * ((p : ℤ) - 1) * ((q : ℤ) - 1) * ((r : ℤ) - 1)
      = (p : ℤ) * (q : ℤ) * (r : ℤ) - 1 := by
    have h1 : ((k * ((p - 1) * (q - 1) * (r - 1)) : ℕ) : ℤ) = ((p * q * r - 1 : ℕ) : ℤ) := by
      exact_mod_cast h
    rw [Nat.cast_sub hple, hpqr] at h1
    push_cast at h1
    rw [hp1, hq1, hr1] at h1
    nlinarith [h1]
  have key : ((r : ℤ) - 1) * ((k : ℤ) * ((p : ℤ) - 1) * ((q : ℤ) - 1) - (p : ℤ) * (q : ℤ))
      = (p : ℤ) * (q : ℤ) - 1 := by nlinarith [hZ]
  have hr1z : (2 : ℤ) ≤ (r : ℤ) - 1 := by
    have h3 : (3 : ℤ) ≤ (r : ℤ) := by
      have : 3 ≤ r := by have := hr.two_le; omega
      exact_mod_cast this
    linarith
  have hpz : (0 : ℤ) < (p : ℤ) := by linarith
  have hqz : (0 : ℤ) < (q : ℤ) := by linarith
  have hpqz : (0 : ℤ) < (p : ℤ) * (q : ℤ) := mul_pos hpz hqz
  have hDpos : 0 < (k : ℤ) * ((p : ℤ) - 1) * ((q : ℤ) - 1) - (p : ℤ) * (q : ℤ) := by
    by_contra hle
    push_neg at hle
    have h1 : ((r : ℤ) - 1) * ((k : ℤ) * ((p : ℤ) - 1) * ((q : ℤ) - 1) - (p : ℤ) * (q : ℤ)) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (by linarith) hle
    nlinarith [key, h1, hpqz]
  have h2D : 2 * ((k : ℤ) * ((p : ℤ) - 1) * ((q : ℤ) - 1) - (p : ℤ) * (q : ℤ))
      ≤ (p : ℤ) * (q : ℤ) - 1 := by
    have hmul := mul_le_mul_of_nonneg_right hr1z (le_of_lt hDpos)
    nlinarith [key, hmul]
  have hk2 : k ≤ 2 := by
    by_contra hcon
    push_neg at hcon
    have hk3 : (3 : ℤ) ≤ (k : ℤ) := by exact_mod_cast hcon
    have hpz3 : (3 : ℤ) ≤ (p : ℤ) := by exact_mod_cast hp3
    have hqz3 : (3 : ℤ) ≤ (q : ℤ) := by exact_mod_cast hq3
    have hpq5 : 5 ≤ p ∨ 5 ≤ q := by
      by_contra hcon5
      push_neg at hcon5
      have hp4 : p ≤ 4 := by omega
      have hq4 : q ≤ 4 := by omega
      have hpne4 : p ≠ 4 := by
        intro e
        subst e
        norm_num at hp
      have hqne4 : q ≠ 4 := by
        intro e
        subst e
        norm_num at hq
      omega
    have hp1z : (1 : ℤ) ≤ (p : ℤ) - 2 := by linarith
    have hq1z : (1 : ℤ) ≤ (q : ℤ) - 2 := by linarith
    have hdist : (3 : ℤ) ≤ ((p : ℤ) - 2) * ((q : ℤ) - 2) := by
      rcases hpq5 with h5 | h5
      · have hp5z : (3 : ℤ) ≤ (p : ℤ) - 2 := by
          have : (5 : ℤ) ≤ (p : ℤ) := by exact_mod_cast h5
          linarith
        nlinarith [hp5z, hq1z]
      · have hq5z : (3 : ℤ) ≤ (q : ℤ) - 2 := by
          have : (5 : ℤ) ≤ (q : ℤ) := by exact_mod_cast h5
          linarith
        nlinarith [hq5z, hp1z]
    have hb1 : 3 * (p : ℤ) * (q : ℤ)
        ≤ 2 * (k : ℤ) * ((p : ℤ) - 1) * ((q : ℤ) - 1) := by nlinarith [hk3, hpz3, hqz3, hdist]
    nlinarith [h2D, hb1]
  have hk_eq : k = 2 := le_antisymm hk2 hk
  subst hk_eq
  exact totient_three_primes_ne hp hq hr hpq hpr hqr h0


#print axioms k_totient_two_ne
#print axioms odd_of_k_totient_eq
#print axioms squarefree_of_k_totient_eq
#print axioms k_totient_three_ne

