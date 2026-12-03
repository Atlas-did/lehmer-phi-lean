import Mathlib
set_option maxHeartbeats 2000000
example (p q : ℤ) (hp : 3 ≤ p) (hq : 5 ≤ q) : (1:ℤ) < p * q := by nlinarith
example (p q r : ℤ) (hp : 3 ≤ p) (hq : 5 ≤ q) (hr : 7 ≤ r) : (1:ℤ) < p * q * r := by nlinarith
