import LehmerObstructions

/-! Residue constraints on the quotient-two branch, without a small-omega bound. -/

namespace LehmerResidueThree

theorem exists_prime_one_mod_three {n : ℕ} (hn : 0 < n)
    (h : 2 * n.totient = n - 1) :
    ∃ p ∈ n.primeFactors, p % 3 = 1 := by
  have hsf := squarefree_of_k_totient_eq (by decide : 1 ≤ 2) hn h
  have hnot3 : ¬ 3 ∣ n := fun h3 => LehmerObstructions.two_totient_ne_of_three_dvd hn h3 h
  by_contra hnone
  have hphi : n.totient = ∏ p ∈ n.primeFactors, (p - 1) := by
    rw [Nat.totient_eq_div_primeFactors_mul, Nat.prod_primeFactors_of_squarefree hsf,
      Nat.div_self hn, one_mul]
  have hmod (p : ℕ) (hp : p ∈ n.primeFactors) : (p - 1) % 3 = 1 := by
    have hprime := Nat.prime_of_mem_primeFactors hp
    have hpn := Nat.dvd_of_mem_primeFactors hp
    have hp0 : p % 3 ≠ 0 := by
      intro heq
      exact hnot3 ((Nat.dvd_of_mod_eq_zero heq).trans hpn)
    have hp1 : p % 3 ≠ 1 := fun hh => hnone ⟨p, hp, hh⟩
    have := hprime.two_le
    have := Nat.mod_lt p (by decide : 0 < 3)
    omega
  have hprod : Nat.ModEq 3 (∏ p ∈ n.primeFactors, (p - 1)) 1 :=
    Nat.ModEq.prod_one hmod
  have hphi3 : n.totient % 3 = 1 := by rw [hphi]; exact hprod
  have heq := congrArg (fun x : ℕ => x % 3) h
  rw [Nat.mul_mod, hphi3] at heq
  have hnmod := Nat.mod_lt n (by decide : 0 < 3)
  have hn0 : n % 3 ≠ 0 := fun hh => hnot3 (Nat.dvd_of_mod_eq_zero hh)
  omega

theorem solution_one_mod_three {n : ℕ} (hn : 0 < n)
    (h : 2 * n.totient = n - 1) : n % 3 = 1 := by
  obtain ⟨p, hp, hp3⟩ := exists_prime_one_mod_three hn h
  have hprime := Nat.prime_of_mem_primeFactors hp
  have hpn := Nat.dvd_of_mem_primeFactors hp
  have h3p : 3 ∣ p - 1 := Nat.dvd_of_mod_eq_zero (by have := hprime.two_le; omega)
  have h3phi : 3 ∣ n.totient :=
    h3p.trans (LehmerObstructions.prime_pred_dvd_totient hprime hpn)
  have h3pred : 3 ∣ n - 1 := by
    rw [← h]
    exact dvd_mul_of_dvd_right h3phi 2
  have := Nat.mod_eq_zero_of_dvd h3pred
  omega

theorem no_solution_when_all_primes_two_mod_three {n : ℕ} (hn : 0 < n)
    (hprimes : ∀ p ∈ n.primeFactors, p % 3 = 2) :
    2 * n.totient ≠ n - 1 := by
  intro h
  obtain ⟨p, hp, h1⟩ := exists_prime_one_mod_three hn h
  have := hprimes p hp
  omega

/-- In the platform's indexing, a counterexample can occur only at a multiple of six. -/
theorem a037225_index_divisible_six (n : ℕ) (h : (2 * n + 1).totient = n) : 6 ∣ n := by
  have hn : 0 < n := by
    by_contra hn
    have : n = 0 := by omega
    subst n
    norm_num at h
  have htwo : 2 * (2 * n + 1).totient = 2 * n + 1 - 1 := by omega
  have hmod := solution_one_mod_three (by omega : 0 < 2 * n + 1) htwo
  have heven : Even n := by
    rw [← h]
    exact Nat.totient_even (by omega)
  have hn2 := Nat.mod_eq_zero_of_dvd (even_iff_two_dvd.mp heven)
  exact Nat.dvd_of_mod_eq_zero (by omega)

theorem a037225_ne_of_index_not_divisible_six (n : ℕ) (hn : ¬ 6 ∣ n) :
    (2 * n + 1).totient ≠ n := by
  intro h
  exact hn (a037225_index_divisible_six n h)

/-- An H4 counterexample satisfies a stronger modulus and the known factor bound. -/
theorem a037225_counterexample_constraints (n : ℕ) (h : (2 * n + 1).totient = n) :
    6 ∣ n ∧ (2 * n + 1) % 12 = 1 ∧
      6 ≤ (2 * n + 1).primeFactors.card ∧
      ∃ p ∈ (2 * n + 1).primeFactors, p % 3 = 1 := by
  have htwo : 2 * (2 * n + 1).totient = 2 * n + 1 - 1 := by omega
  have hd := a037225_index_divisible_six n h
  have hdmod := Nat.mod_eq_zero_of_dvd hd
  refine ⟨hd, by omega, ?_, exists_prime_one_mod_three (by omega) htwo⟩
  exact LehmerK.six_le_prime_factors_card (by decide) (by omega) htwo

#print axioms exists_prime_one_mod_three
#print axioms solution_one_mod_three
#print axioms no_solution_when_all_primes_two_mod_three
#print axioms a037225_ne_of_index_not_divisible_six
#print axioms a037225_counterexample_constraints

end LehmerResidueThree
