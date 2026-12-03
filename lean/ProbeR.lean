import Mathlib

def T : Finset ℕ := {5,7,11,13,17,19,23,29,31,37}

def good : Finset (Finset ℕ) :=
  (T.powerset.filter (fun U => U.card = 7)).filter (fun U => 2 * (∏ p ∈ U, (p - 1)) < (∏ p ∈ U, p))

example : good = ({{5,7,11,13,17,19,23}, {5,7,11,13,17,19,29}, {5,7,11,13,17,19,31}, {5,7,11,13,17,19,37}} : Finset (Finset ℕ)) := by
  decide