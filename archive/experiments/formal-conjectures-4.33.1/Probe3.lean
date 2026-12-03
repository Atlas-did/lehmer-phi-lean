import FormalConjectures.OEIS.«253187»
open OeisA253187
theorem test1000 : ∀ n ∈ Finset.Icc 0 1000, 0 < a n := by native_decide
