import Mathlib
set_option maxRecDepth 20000 in
example : Nat.Prime 999331 := by decide
set_option maxRecDepth 20000 in
example : ¬ Nat.Prime 993931 := by decide
