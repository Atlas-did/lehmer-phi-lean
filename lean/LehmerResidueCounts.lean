import LehmerLocalCongruences

/-! Count constraints on all prime factors, without an upper bound on their number. -/

namespace LehmerResidueCounts

private theorem product_by_residue (s : Finset ℕ)
    (hs : ∀ q ∈ s, q % 5 = 2 ∨ q % 5 = 3 ∨ q % 5 = 4) :
    (∏ q ∈ s, ((q - 1 : ℕ) : ZMod 5)) =
      (2 : ZMod 5) ^ (s.filter (fun q => q % 5 = 3)).card *
      (3 : ZMod 5) ^ (s.filter (fun q => q % 5 = 4)).card := by
  induction s using Finset.induction_on with
  | empty => simp
  | @insert q s hq ih =>
    have hqs := hs q (Finset.mem_insert_self q s)
    have hrest := ih (fun t ht => hs t (Finset.mem_insert_of_mem ht))
    have hq3 : q ∉ s.filter (fun q => q % 5 = 3) := fun hh => hq (Finset.mem_filter.mp hh).1
    have hq4 : q ∉ s.filter (fun q => q % 5 = 4) := fun hh => hq (Finset.mem_filter.mp hh).1
    have cast_pred {r : ℕ} (hr : q % 5 = r) (hr2 : 2 ≤ r) (hr4 : r ≤ 4) :
        ((q - 1 : ℕ) : ZMod 5) = (r - 1 : ℕ) := by
      apply (ZMod.natCast_eq_natCast_iff' _ _ _).mpr
      have := Nat.mod_le q 5
      omega
    rcases hqs with h2 | h3 | h4
    · rw [Finset.prod_insert hq, cast_pred h2 (by decide) (by decide), hrest]
      simp [Finset.filter_insert, h2]
    · rw [Finset.prod_insert hq, cast_pred h3 (by decide) (by decide), hrest]
      simp [Finset.filter_insert, h3, hq3, pow_succ]
      ring
    · rw [Finset.prod_insert hq, cast_pred h4 (by decide) (by decide), hrest]
      simp [Finset.filter_insert, h4, hq4, pow_succ]
      ring

/-- The number of prime factors in residue r, excluding the factor 5. -/
def count (n r : ℕ) : ℕ := ((n.primeFactors.erase 5).filter (fun q => q % 5 = r)).card

/-- The exact product constraint at 5, expressed only through residue counts. -/
theorem count_product {n : ℕ} (hn : 0 < n)
    (h : 2 * n.totient = n - 1) (h5 : 5 ∣ n) :
    (2 : ZMod 5) ^ count n 3 * (3 : ZMod 5) ^ count n 4 = 3 := by
  have hdiv : n.totient ∣ n - 1 := ⟨2, by omega⟩
  have allowed (q : ℕ) (hq : q ∈ n.primeFactors.erase 5) :
      q % 5 = 2 ∨ q % 5 = 3 ∨ q % 5 = 4 := by
    obtain ⟨hq5, hmem⟩ := Finset.mem_erase.mp hq
    have hp := Nat.prime_of_mem_primeFactors hmem
    have hqn := Nat.dvd_of_mem_primeFactors hmem
    have h0 : q % 5 ≠ 0 := by
      intro heq
      rcases (Nat.dvd_prime hp).mp (Nat.dvd_of_mod_eq_zero heq) with hh | hh <;> omega
    have h1 : q % 5 ≠ 1 := by
      intro heq
      have hd : 5 ∣ q - 1 := Nat.dvd_of_mod_eq_zero (by have := hp.two_le; omega)
      exact LehmerObstructions.prime_not_dvd_prime_pred hn (by decide) hp h5 hqn hdiv hd
    have := Nat.mod_lt q (by decide : 0 < 5)
    omega
  have hp := product_by_residue (n.primeFactors.erase 5) allowed
  have hm := LehmerLocalCongruences.rest_mod_five hn h h5
  have hc : (LehmerLocalCongruences.rest n 5 : ZMod 5) = 3 :=
    (ZMod.natCast_eq_natCast_iff' _ _ _).mpr (by simpa using hm)
  push_cast [LehmerLocalCongruences.rest] at hc
  simpa [count, hp] using hc

private theorem two_pow_reduce (m : ℕ) :
    (2 : ZMod 5) ^ m = (2 : ZMod 5) ^ (m % 4) := by
  calc
    _ = (2 : ZMod 5) ^ (m % 4 + 4 * (m / 4)) := by rw [Nat.mod_add_div]
    _ = _ := by rw [pow_add, pow_mul, show (2 : ZMod 5) ^ 4 = 1 by decide]; simp

private theorem exponent_class (a b : ℕ)
    (h : (2 : ZMod 5) ^ a * (3 : ZMod 5) ^ b = 3) : (a + 3 * b) % 4 = 3 := by
  have he : (2 : ZMod 5) ^ (a + 3 * b) = 3 := by
    rw [pow_add, pow_mul, show (2 : ZMod 5) ^ 3 = 3 by decide]
    exact h
  rw [two_pow_reduce] at he
  have hr := Nat.mod_lt (a + 3 * b) (by decide : 0 < 4)
  generalize hval : (a + 3 * b) % 4 = r at he hr ⊢
  interval_cases r
  · exact False.elim ((by decide : (2 : ZMod 5) ^ 0 ≠ 3) he)
  · exact False.elim ((by decide : (2 : ZMod 5) ^ 1 ≠ 3) he)
  · exact False.elim ((by decide : (2 : ZMod 5) ^ 2 ≠ 3) he)
  · rfl

/-- A congruence on counts, valid with no bound on how many prime factors n has. -/
theorem count_congruence {n : ℕ} (hn : 0 < n)
    (h : 2 * n.totient = n - 1) (h5 : 5 ∣ n) :
    (count n 3 + 3 * count n 4) % 4 = 3 :=
  exponent_class _ _ (count_product hn h h5)

/-- In particular an odd number of other prime factors are 3 or 4 modulo 5. -/
theorem count_sum_odd {n : ℕ} (hn : 0 < n)
    (h : 2 * n.totient = n - 1) (h5 : 5 ∣ n) :
    Odd (count n 3 + count n 4) := by
  have hc := count_congruence hn h h5
  rw [Nat.odd_iff]
  omega

#print axioms count_product
#print axioms count_congruence
#print axioms count_sum_odd

end LehmerResidueCounts
