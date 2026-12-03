import Mathlib
open PowerSeries
example : Finset.HasAntidiagonal.antidiagonal (1:ℕ) = ({(0,1),(1,0)} : Finset (ℕ×ℕ)) := by decide
