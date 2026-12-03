import LehmerExtension

namespace LehmerExtensionExamples

/-- A finite certificate rules out infinitely many prime extensions at once. -/
theorem no_extension_fifteen :
    ∀ k : ℕ, 2 ≤ k → ∀ p : ℕ, p.Prime → Nat.Coprime 15 p →
      k * (15 * p).totient ≠ 15 * p - 1 := by
  apply LehmerExtension.no_extension_of_short_certificate_check (by decide : 1 < 15)
  decide

#print axioms no_extension_fifteen

end LehmerExtensionExamples
