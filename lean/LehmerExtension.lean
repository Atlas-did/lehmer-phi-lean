import Mathlib

/-! Exact one-prime extension constraints. These do not bound the number of factors. -/

namespace LehmerExtension

lemma coefficient_identity {M B p : ℕ} (hM : 1 < M) (hp : 2 ≤ p)
    (h : B * (p - 1) = M * p - 1) :
    M < B ∧ (p - 1) * (B - M) = M - 1 := by
  have hp1 : 1 ≤ p := by omega
  have hMp : 1 ≤ M * p := by nlinarith
  have hid : M * (p - 1) + M = M * p := by
    simpa only [Nat.mul_add, mul_one] using
      congrArg (fun x : ℕ => M * x) (Nat.sub_add_cancel hp1)
  have hraw : B * (p - 1) = M * (p - 1) + (M - 1) := by omega
  have hBM : M < B := by
    by_contra hle
    have hle' : B ≤ M := by omega
    have hmul := Nat.mul_le_mul_right (p - 1) hle'
    omega
  refine ⟨hBM, ?_⟩
  rw [Nat.mul_sub_left_distrib]
  rw [mul_comm (p - 1) B, mul_comm (p - 1) M, hraw]
  omega

/-- A positive integral coefficient and a divisor certificate for the last prime. -/
theorem last_prime_identity {M p k : ℕ} (hM : 1 < M) (hp : p.Prime)
    (hcop : Nat.Coprime M p) (h : k * (M * p).totient = M * p - 1) :
    M < k * M.totient ∧
      (p - 1) * (k * M.totient - M) = M - 1 := by
  rw [Nat.totient_mul hcop, Nat.totient_prime hp] at h
  exact coefficient_identity hM hp.two_le (by simpa [mul_assoc] using h)

theorem last_prime_divisor_certificate {M p k : ℕ} (hM : 1 < M) (hp : p.Prime)
    (hcop : Nat.Coprime M p) (h : k * (M * p).totient = M * p - 1) :
    (k * M.totient - M) ∣ M - 1 ∧ p - 1 ∣ M - 1 := by
  have hid := (last_prime_identity hM hp hcop h).2
  exact ⟨⟨p - 1, by simpa [mul_comm] using hid.symm⟩, ⟨_, hid.symm⟩⟩

/-- Fixing M and k determines p exactly, with no finite search over p. -/
theorem last_prime_formula {M p k : ℕ} (hM : 1 < M) (hp : p.Prime)
    (hcop : Nat.Coprime M p) (h : k * (M * p).totient = M * p - 1) :
    p = (M - 1) / (k * M.totient - M) + 1 := by
  obtain ⟨hpos, hid⟩ := last_prime_identity hM hp hcop h
  have hD : 0 < k * M.totient - M := by omega
  have heq : (M - 1) / (k * M.totient - M) = p - 1 := by
    rw [← hid, Nat.mul_div_cancel _ hD]
  have := hp.two_le
  omega

/-- Two prime extensions with the same base and quotient coincide. -/
theorem last_prime_unique {M p q k : ℕ} (hM : 1 < M)
    (hp : p.Prime) (hq : q.Prime) (hcp : Nat.Coprime M p) (hcq : Nat.Coprime M q)
    (h1 : k * (M * p).totient = M * p - 1)
    (h2 : k * (M * q).totient = M * q - 1) : p = q := by
  rw [last_prime_formula hM hp hcp h1, last_prime_formula hM hq hcq h2]

/-- The last prime cannot exceed its complementary product. -/
theorem last_prime_le_base {M p k : ℕ} (hM : 1 < M) (hp : p.Prime)
    (hcop : Nat.Coprime M p) (h : k * (M * p).totient = M * p - 1) : p ≤ M := by
  obtain ⟨hpos, hid⟩ := last_prime_identity hM hp hcop h
  have hD : 1 ≤ k * M.totient - M := by omega
  have hle := Nat.mul_le_mul_left (p - 1) hD
  rw [hid] at hle
  have := hp.two_le
  omega

/-- The coefficient identity is sufficient as well as necessary. -/
theorem last_prime_iff {M p k : ℕ} (hM : 1 < M) (hp : p.Prime)
    (hcop : Nat.Coprime M p) :
    k * (M * p).totient = M * p - 1 ↔
      M < k * M.totient ∧ (p - 1) * (k * M.totient - M) = M - 1 := by
  constructor
  · exact last_prime_identity hM hp hcop
  · rintro ⟨hpos, hid⟩
    rw [Nat.totient_mul hcop, Nat.totient_prime hp]
    have hraw : (k * M.totient) * (p - 1) =
        (k * M.totient - M) * (p - 1) + M * (p - 1) := by
      rw [← Nat.add_mul, Nat.sub_add_cancel (by omega : M ≤ k * M.totient)]
    have hbase : M * (p - 1) + M = M * p := by
      simpa only [Nat.mul_add, mul_one] using
        congrArg (fun x : ℕ => M * x)
          (Nat.sub_add_cancel (by have := hp.two_le; omega : 1 ≤ p))
    rw [mul_comm (k * M.totient - M) (p - 1), hid] at hraw
    have : (k * M.totient) * (p - 1) = M * p - 1 := by omega
    simpa [mul_assoc] using this

/-- An explicit bound for the quotient once the complementary base is fixed. -/
theorem quotient_bound_for_base {M p k : ℕ} (hM : 1 < M) (hp : p.Prime)
    (hcop : Nat.Coprime M p) (h : k * (M * p).totient = M * p - 1) :
    k * M.totient ≤ 2 * M - 1 := by
  obtain ⟨hpos, hid⟩ := last_prime_identity hM hp hcop h
  have hp1 : 1 ≤ p - 1 := by have := hp.two_le; omega
  have hle := Nat.mul_le_mul_right (k * M.totient - M) hp1
  rw [hid] at hle
  omega

/-- The only possible last-prime candidate for a fixed base and quotient. -/
def candidate (M k : ℕ) : ℕ := (M - 1) / (k * M.totient - M) + 1

/-- A computable certificate, equivalent to the existence of a prime extension. -/
def ExtensionCertificate (M k : ℕ) : Prop :=
  M < k * M.totient ∧ (k * M.totient - M) ∣ M - 1 ∧
    (candidate M k).Prime ∧ Nat.Coprime M (candidate M k)

instance (M k : ℕ) : Decidable (ExtensionCertificate M k) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _))

theorem has_prime_extension_iff {M k : ℕ} (hM : 1 < M) :
    (∃ p : ℕ, p.Prime ∧ Nat.Coprime M p ∧ k * (M * p).totient = M * p - 1) ↔
      ExtensionCertificate M k := by
  constructor
  · rintro ⟨p, hp, hcop, h⟩
    have hpos := (last_prime_identity hM hp hcop h).1
    have hdiv := (last_prime_divisor_certificate hM hp hcop h).1
    have hp_eq : p = candidate M k := last_prime_formula hM hp hcop h
    subst p
    exact ⟨hpos, hdiv, hp, hcop⟩
  · rintro ⟨hpos, hdiv, hp, hcop⟩
    refine ⟨candidate M k, hp, hcop, (last_prime_iff hM hp hcop).mpr ⟨hpos, ?_⟩⟩
    simp only [candidate, Nat.add_sub_cancel]
    exact Nat.div_mul_cancel hdiv

theorem quotient_lt_twice_base {M p k : ℕ} (hM : 1 < M) (hp : p.Prime)
    (hcop : Nat.Coprime M p) (h : k * (M * p).totient = M * p - 1) : k < 2 * M := by
  have hbound := quotient_bound_for_base hM hp hcop h
  have hphi : 1 ≤ M.totient := by
    have := Nat.totient_pos.mpr (by omega : 0 < M)
    omega
  have hle := Nat.mul_le_mul_left k hphi
  omega

/-- Finite checking of the quotient closes every prime extension of a fixed base. -/
theorem no_extension_of_certificate_check {M : ℕ} (hM : 1 < M)
    (hcheck : ∀ k ∈ Finset.Ico 2 (2 * M), ¬ ExtensionCertificate M k) :
    ∀ k : ℕ, 2 ≤ k → ∀ p : ℕ, p.Prime → Nat.Coprime M p →
      k * (M * p).totient ≠ M * p - 1 := by
  intro k hk p hp hcop h
  have hupper := quotient_lt_twice_base hM hp hcop h
  exact hcheck k (Finset.mem_Ico.mpr ⟨hk, hupper⟩)
    ((has_prime_extension_iff hM).mp ⟨p, hp, hcop, h⟩)

/-- A sharper computable quotient limit: often only two or three quotients remain. -/
def quotientLimit (M : ℕ) : ℕ := (2 * M - 1) / M.totient

theorem quotient_le_limit {M p k : ℕ} (hM : 1 < M) (hp : p.Prime)
    (hcop : Nat.Coprime M p) (h : k * (M * p).totient = M * p - 1) :
    k ≤ quotientLimit M := by
  have hphi : 0 < M.totient := Nat.totient_pos.mpr (by omega)
  exact (Nat.le_div_iff_mul_le hphi).mpr (quotient_bound_for_base hM hp hcop h)

theorem no_extension_of_short_certificate_check {M : ℕ} (hM : 1 < M)
    (hcheck : ∀ k ∈ Finset.Icc 2 (quotientLimit M), ¬ ExtensionCertificate M k) :
    ∀ k : ℕ, 2 ≤ k → ∀ p : ℕ, p.Prime → Nat.Coprime M p →
      k * (M * p).totient ≠ M * p - 1 := by
  intro k hk p hp hcop h
  have hupper := quotient_le_limit hM hp hcop h
  exact hcheck k (Finset.mem_Icc.mpr ⟨hk, hupper⟩)
    ((has_prime_extension_iff hM).mp ⟨p, hp, hcop, h⟩)

#print axioms last_prime_identity
#print axioms last_prime_formula
#print axioms last_prime_unique
#print axioms last_prime_le_base
#print axioms last_prime_iff
#print axioms quotient_bound_for_base
#print axioms has_prime_extension_iff
#print axioms no_extension_of_certificate_check
#print axioms no_extension_of_short_certificate_check

end LehmerExtension
