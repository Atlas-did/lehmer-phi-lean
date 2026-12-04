import LehmerObstructions

/-! Local necessary conditions for k * phi(n) = n - 1, with no omega bound.
These are elementary consequences of the equation, not a solution of Lehmer's problem. -/

namespace LehmerLocalCongruences

/-- The totient factors left after removing one prime divisor. -/
def rest (n p : ℕ) : ℕ := ∏ q ∈ n.primeFactors.erase p, (q - 1)

/-- At every prime divisor p, the remaining product is the inverse of k modulo p. -/
theorem inverse_at_prime {n k p : ℕ} (hn : 0 < n) (hk : 1 ≤ k)
    (h : k * n.totient = n - 1) (hp : p.Prime) (hpn : p ∣ n) :
    (k : ZMod p) * (rest n p : ZMod p) = 1 := by
  have hsf := squarefree_of_k_totient_eq hk hn h
  have hmem : p ∈ n.primeFactors := Nat.mem_primeFactors.mpr ⟨hp, hpn, by omega⟩
  have hphi : n.totient = (p - 1) * rest n p := by
    rw [Nat.totient_eq_div_primeFactors_mul, Nat.prod_primeFactors_of_squarefree hsf,
      Nat.div_self hn, one_mul]
    exact (Finset.mul_prod_erase n.primeFactors (fun q => q - 1) hmem).symm
  have hsum : k * ((p - 1) * rest n p) + 1 = n := by rw [← hphi, h]; omega
  have hpcast : (p : ZMod p) = 0 := ZMod.natCast_self p
  have hncast : (n : ZMod p) = 0 := (ZMod.natCast_eq_zero_iff n p).mpr hpn
  have hpred : ((p - 1 : ℕ) : ZMod p) = -1 := by
    have := congrArg (fun x : ℕ => (x : ZMod p)) (Nat.sub_add_cancel (by have := hp.two_le; omega : 1 ≤ p))
    push_cast at this
    linear_combination this + hpcast
  have heq := congrArg (fun x : ℕ => (x : ZMod p)) hsum
  push_cast at heq
  rw [hpred, hncast] at heq
  linear_combination -heq

/-- Specialization to the quotient-two branch at 5. -/
theorem rest_mod_five {n : ℕ} (hn : 0 < n)
    (h : 2 * n.totient = n - 1) (h5 : 5 ∣ n) : rest n 5 % 5 = 3 := by
  have hinv := inverse_at_prime hn (by decide : 1 ≤ 2) h (by decide : Nat.Prime 5) h5
  have hrest : (rest n 5 : ZMod 5) = 3 := by
    have heq := congrArg (fun x : ZMod 5 => 3 * x) hinv
    norm_num [← mul_assoc] at heq
    rw [show (6 : ZMod 5) = 1 by decide, one_mul] at heq
    exact heq
  have hv := congrArg ZMod.val hrest
  norm_num [ZMod.val_natCast] at hv
  exact hv

/-- If 5 divides a quotient-two solution, another prime factor is 3 or 4 modulo 5.
There is no bound on the number or size of prime factors. -/
theorem exists_prime_three_or_four_mod_five {n : ℕ} (hn : 0 < n)
    (h : 2 * n.totient = n - 1) (h5 : 5 ∣ n) :
    ∃ q ∈ n.primeFactors.erase 5, q % 5 = 3 ∨ q % 5 = 4 := by
  by_contra hnone
  have hdiv : n.totient ∣ n - 1 := ⟨2, by omega⟩
  have hmod (q : ℕ) (hq : q ∈ n.primeFactors.erase 5) : (q - 1) % 5 = 1 := by
    obtain ⟨hq5, hmem⟩ := Finset.mem_erase.mp hq
    have hprime := Nat.prime_of_mem_primeFactors hmem
    have hqn := Nat.dvd_of_mem_primeFactors hmem
    have h0 : q % 5 ≠ 0 := by
      intro heq
      rcases (Nat.dvd_prime hprime).mp (Nat.dvd_of_mod_eq_zero heq) with hh | hh <;> omega
    have h1 : q % 5 ≠ 1 := by
      intro heq
      have hd : 5 ∣ q - 1 := Nat.dvd_of_mod_eq_zero (by have := hprime.two_le; omega)
      exact LehmerObstructions.prime_not_dvd_prime_pred hn (by decide) hprime h5 hqn hdiv hd
    have h34 : ¬ (q % 5 = 3 ∨ q % 5 = 4) := fun hh => hnone ⟨q, hq, hh⟩
    have := hprime.two_le
    have := Nat.mod_lt q (by decide : 0 < 5)
    omega
  have hprod : Nat.ModEq 5 (rest n 5) 1 := Nat.ModEq.prod_one hmod
  have hthree := rest_mod_five hn h h5
  change rest n 5 % 5 = 1 % 5 at hprod
  omega

/-- A uniform exclusion of products of 5 and primes congruent to 2 modulo 5. -/
theorem no_solution_of_five_and_all_two_mod_five {n : ℕ} (hn : 0 < n)
    (h5 : 5 ∣ n) (hprimes : ∀ q ∈ n.primeFactors.erase 5, q % 5 = 2) :
    2 * n.totient ≠ n - 1 := by
  intro h
  obtain ⟨q, hq, h34⟩ := exists_prime_three_or_four_mod_five hn h h5
  have := hprimes q hq
  omega

#print axioms inverse_at_prime
#print axioms rest_mod_five
#print axioms exists_prime_three_or_four_mod_five
#print axioms no_solution_of_five_and_all_two_mod_five

end LehmerLocalCongruences
