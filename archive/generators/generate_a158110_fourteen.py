"""Compute the next coefficient from the exact recurrence and emit a Lean certificate."""
from fractions import Fraction
import json
from pathlib import Path
import re

root = Path("D:/MathResearch")
coefficients = [Fraction(1)]
for n in range(1, 15):
    coefficients.append(sum(coefficients[i] * 2 ** ((n - i) ** 3) for i in range(n)) / n)
assert all(a.denominator == 1 for a in coefficients)
old = (root / "lean/lehmer/OEIS158110.lean").read_text(encoding="utf-8")
for index, value in re.findall(r"lemma a_\w+ : a (\d+) = (\d+) := by", old):
    assert coefficients[int(index)] == int(value)
names = ["zero", "one", "two", "three", "four", "five", "six", "seven", "eight", "nine", "ten", "eleven", "twelve", "thirteen"]
rewrites = ", ".join("a_" + name for name in names)
value = coefficients[14].numerator
source = f"""import OEIS158110Recurrence

/-! The fourteenth coefficient of OEIS A158110, certified from its exact recurrence.
The value was computed externally; Lean checks the rational arithmetic and its
connection to the formal power series. This is one coefficient, not a general
integrality or positivity theorem for the sequence. -/

set_option exponentiation.threshold 4096

namespace OeisA158110

theorem a_fourteen : a 14 = {value} := by
  have h := coefficient_recurrence 13
  norm_num [Finset.sum_range_succ, {rewrites}] at h
  linarith

end OeisA158110
"""
target = root / "lean/lehmer/OEIS158110Fourteen.lean"
assert not target.exists()
target.write_text(source, encoding="utf-8")
data = {"index": 14, "value": str(value), "decimal_digits": len(str(value)),
        "method": "Exact rational logarithmic-derivative recurrence; value verified by Lean theorem a_fourteen"}
(root / "notes/data/a158110-fourteen.json").write_text(json.dumps(data, indent=2) + "\n", encoding="utf-8")
print("a14 digits:", len(str(value)))
