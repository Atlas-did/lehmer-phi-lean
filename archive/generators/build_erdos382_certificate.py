"""Generate the finite Erdos 382 proof from explicit prime factorizations.

SymPy supplies certificates only; Lean checks every factorization and prime.
"""
from pathlib import Path
from sympy import factorint

WORKSPACE = Path("D:/MathResearch")
LOW = 436502026483
HIGH = LOW + 12
NAMESPACE = "OMA.R_Erdos382_erdos_382_parts_ii_R1_H2_R1"
lines = [
    "import OMAReductions.R_Erdos382_erdos_382_parts_ii_R1_H2_R1", "",
    "/-! Erdős 382 (ii), gaps 9 through 12: an explicit interval certificate.",
    "Every integer in [436502026483, 436502026495] is factored into primes.",
    "The largest prime factor is 660683, whose square is the interval's centre.",
    "All arithmetic and primality certificates are checked by the Lean kernel. -/", "",
    "set_option maxHeartbeats 4000000 in",
    f"theorem OMA.solution : {NAMESPACE}.H1 := by",
    f"  unfold {NAMESPACE}.H1", "  intro k _h9 h12",
    f"  refine ⟨{LOW}, {HIGH}, ?_, by omega⟩",
    "  unfold Erdos382.LargestPrimeRepeated",
    "  refine ⟨by norm_num, by norm_num, by norm_num, ?_⟩",
]
product = " * ".join(map(str, range(LOW, HIGH + 1)))
lines.extend([
    f"  have hproduct : (∏ m ∈ Finset.Icc {LOW} {HIGH}, m) = {product} := by decide",
    "  rw [hproduct]",
    f"  have hmax : Nat.maxPrimeFac ({product}) = 660683 := by",
    "    repeat rw [Nat.maxPrimeFac_mul (by norm_num) (by norm_num)]",
])
for index, number in enumerate(range(LOW, HIGH + 1)):
    factors = sorted(factorint(number).items())
    expansion = " * ".join(str(p) if e == 1 else f"{p} ^ {e}" for p, e in factors)
    lines.extend([
        f"    have h{index} : Nat.maxPrimeFac {number} = {max(p for p, _ in factors)} := by",
        f"      rw [show ({number} : ℕ) = {expansion} by norm_num]",
        "      repeat rw [Nat.maxPrimeFac_mul (by norm_num) (by norm_num)]",
    ])
    for exponent in sorted({int(e) for _, e in factors if e != 1}):
        lines.append(f"      simp only [Nat.maxPrimeFac_pow (by norm_num : ({exponent} : ℕ) ≠ 0)]")
    rewrites = ",\n          ".join(
        f"Nat.Prime.maxPrimeFac_eq_self (by norm_num : Nat.Prime {prime})"
        for prime, _ in factors
    )
    lines.append(f"      rw [{rewrites}]")
    if len(factors) > 1:
        lines.append("      norm_num")
lines.extend([
    "    rw [" + ", ".join(f"h{i}" for i in range(13)) + "]",
    "    norm_num", "  rw [hmax]", "  norm_num [Nat.dvd_iff_mod_eq_zero]", "",
])
destination = WORKSPACE / "repos/oma-pending-proofs/proofs/Erdos382.erdos_382.parts.ii.R1.H2.R1.H1.lean"
if destination.exists():
    raise SystemExit("Refusing to overwrite an existing proof")
destination.write_text("\n".join(lines), encoding="utf-8")
print(destination)
