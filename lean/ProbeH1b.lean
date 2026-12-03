import Mathlib

abbrev Plane := EuclideanSpace ℝ (Fin 2)

def H1 : Prop :=
  ∀ W1 W2 W3 : Finset Plane, Disjoint W1 W2 → Disjoint W1 W3 → Disjoint W2 W3 → (W1 ∪ W2 ∪ W3).card = W1.card + W2.card + W3.card

theorem test : H1 := by
  intro W1 W2 W3 h12 h13 h23
  rw [Finset.card_union_of_disjoint]
  · rw [Finset.card_union_of_disjoint h12]
  · exact Finset.disjoint_union_left.mpr ⟨h13, h23⟩
