import Mathlib

namespace OMA.R_Erdos101_erdos_101_R3_H2_R3_H2_R2_H2_R3_H3_R2

def H3 : Prop :=
  ∀ h1 h2 h3 s1 t : ℝ, h3 = (1 - s1) * h1 + s1 * h2 → t * h3 = s1 * h2 → (1 - t) * h3 = (1 - s1) * h1

theorem OMA.solution : OMA.R_Erdos101_erdos_101_R3_H2_R3_H2_R2_H2_R3_H3_R2.H3 := by
  intro h1 h2 h3 s1 t h3def ht
  calc (1 - t) * h3 = h3 - t * h3 := by rw [sub_mul, one_mul]
    _ = h3 - s1 * h2 := by rw [ht]
    _ = ((1 - s1) * h1 + s1 * h2) - s1 * h2 := by rw [h3def]
    _ = (1 - s1) * h1 := by rw [add_sub_cancel_right]

end OMA.R_Erdos101_erdos_101_R3_H2_R3_H2_R2_H2_R3_H3_R2
