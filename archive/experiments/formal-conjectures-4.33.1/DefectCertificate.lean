import Mathlib

namespace DefectCertificate

def value : List (ℕ × ℕ) → ℕ
  | [] => 1
  | (p,e) :: fs => p ^ e * value fs

def valid (fs : List (ℕ × ℕ)) : Prop := ∀ pe ∈ fs, Nat.Prime pe.1

def divisors : List (ℕ × ℕ) → List ℕ
  | [] => [1]
  | (p,e) :: fs => (List.range (e+1)).flatMap fun i =>
      (divisors fs).map fun a => p^i*a

theorem complete {fs : List (ℕ × ℕ)} (hv : valid fs) {a : ℕ}
    (ha : a ∣ value fs) : a ∈ divisors fs := by
  induction fs generalizing a with
  | nil =>
    have : a = 1 := Nat.dvd_one.mp ha
    simp [divisors, this]
  | cons pe fs ih =>
    obtain ⟨p,e⟩ := pe
    obtain ⟨b,c,hb,hc,rfl⟩ := dvd_mul.mp ha
    obtain ⟨i,hi,rfl⟩ := (Nat.dvd_prime_pow (hv (p,e) (by simp))).mp hb
    have hvc : valid fs := fun q hq => hv q (by simp [hq])
    simp only [divisors, List.mem_flatMap, List.mem_range, List.mem_map]
    exact ⟨i, by omega, c, ih hvc hc, rfl⟩

def test (h a : ℕ) : Bool :=
  if h+4 ≤ a ∧ (a-h)%2 = 0 then
    let d := (a-h)/2
    decide (¬ ((3*(d:ℤ)+h ∣ (h:ℤ)^4-81) ∧
      4*(3*(d:ℤ)+h)^2*(2*(d:ℤ)+h) ∣ (d:ℤ)^4-1))
  else true

def Check (h : ℕ) (fs : List (ℕ × ℕ)) : Prop :=
  value fs = ((h:ℤ)^4-16).natAbs ∧ valid fs ∧
    (divisors fs).all (test h) = true

theorem sound {h : ℕ} {fs : List (ℕ × ℕ)} (hc : Check h fs)
    (d : ℤ) (hd : 2 ≤ d) (hb : 2*d+h ∣ (h:ℤ)^4-16)
    (ha : 3*d+h ∣ (h:ℤ)^4-81) :
    ¬ (4*(3*d+h)^2*(2*d+h) ∣ d^4-1) := by
  intro bad
  have hd0 : 0 ≤ d := by omega
  lift d to ℕ using hd0 with d hdEq
  have hn : 2*d+h ∣ ((h:ℤ)^4-16).natAbs := by
    exact_mod_cast Int.natAbs_dvd_natAbs.mpr hb
  rw [← hc.1] at hn
  have hm := complete hc.2.1 hn
  have ht := List.all_eq_true.mp hc.2.2 (2*d+h) hm
  have he : (2*d+h-h)/2 = d := by omega
  simp only [test, show h+4 ≤ 2*d+h by omega, show (2*d+h-h)%2=0 by omega,
    and_self, ↓reduceIte, he, decide_eq_true_eq] at ht
  exact ht ⟨ha,bad⟩

end DefectCertificate
