import FormalConjectures.OEIS.«253187»
open OeisA253187
example : 0 < a 10 := by native_decide
example : ∀ n ∈ Finset.Icc 0 100, 0 < a n := by native_decide
