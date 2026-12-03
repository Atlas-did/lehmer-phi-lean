import Mathlib
 theorem algebra_audit (R : Type*) [EuclideanDomain R] : IsDomain R ∧ UniqueFactorizationMonoid R :=
  ⟨inferInstance, inferInstance⟩
#print axioms algebra_audit
#print EuclideanDomain
