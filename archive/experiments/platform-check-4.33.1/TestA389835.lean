import OMAReductions.R_oeis_a389835_R1

set_option maxRecDepth 100000
set_option maxHeartbeats 2000000

example : OMA.S_oeis_a389835.wt (Nat.fib 4366) = 1611 := by decide
example : (4366 : ℝ) < (1611 : ℝ) * Real.exp 1 := by
  nlinarith [Real.exp_one_gt_d9]
