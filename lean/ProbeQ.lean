import Mathlib

def T : Finset ℕ := {5,7,11,13,17,19,23,29,31,37}

example : ∀ U ∈ T.powerset.filter (fun U => U.card = 7),
    2 * (∏ p ∈ U, (p - 1)) < (∏ p ∈ U, p) →
    U = ({5,7,11,13,17,19,23} : Finset ℕ) ∨
    U = ({5,7,11,13,17,19,29} : Finset ℕ) ∨
    U = ({5,7,11,13,17,19,31} : Finset ℕ) ∨
    U = ({5,7,11,13,17,19,37} : Finset ℕ) := by
  decide