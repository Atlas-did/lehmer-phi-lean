"""Audit key current Lehmer declarations and source-copy equality."""
from datetime import datetime, timezone
import hashlib
import json
from pathlib import Path
import re
import subprocess
import uuid

root = Path("D:/MathResearch")
project = root / "lean/lehmer"
output = root / "repos/oma-pending-proofs/docs/verification"
output.mkdir(exist_ok=True)
declarations = [
    "LehmerK.k_totient_ne_of_small_omega", "LehmerSeven.seven_le_omega",
    "LehmerEight.eight_le_omega", "LehmerA037225.omega_ge_seven_of_dvd",
    "LehmerA037225.h4_counterexample_constraints", "LehmerA037225.pow_two_dvd_pred",
    "LehmerA037225.h4_mod_256", "OeisA158110.a_thirteen",
    "LehmerA037225.omega_ge_eight_of_dvd", "LehmerA037225.h4_mod_512",
    "LehmerA037225.h4_counterexample_constraints_eight",
    "OeisA158110.coeff_derivative_logSeries", "OeisA158110.coefficient_recurrence",
    "OeisA158110.a_fourteen",
    "LehmerLocalCongruences.inverse_at_prime",
    "LehmerLocalCongruences.rest_mod_five",
    "LehmerLocalCongruences.exists_prime_three_or_four_mod_five",
    "LehmerLocalCongruences.no_solution_of_five_and_all_two_mod_five",
    "LehmerResidueCounts.count_product", "LehmerResidueCounts.count_congruence",
    "LehmerResidueCounts.count_sum_odd",
]
probe = project / ("LocalReleaseAudit_" + uuid.uuid4().hex + ".lean")
probe.write_text("import KPhiSmallOmega\nimport OmegaEight\nimport A037225OmegaEight\n"
                 "import OEIS158110Fourteen\nimport LehmerLocalCongruences\nimport LehmerResidueCounts\n" + "\n".join("#print axioms " + d for d in declarations) + "\n", encoding="utf-8")
try:
    result = subprocess.run(["lake", "env", "lean", probe.name], cwd=project,
                            capture_output=True, encoding="utf-8", errors="replace", timeout=600)
finally:
    probe.unlink(missing_ok=True)
log = result.stdout + result.stderr
(output / "lehmer-axioms.log").write_text(log, encoding="utf-8")
rows = []
for declaration in declarations:
    match = re.search(re.escape("'" + declaration + "'") + r" depends on axioms: \[(.*?)\]", log, re.S)
    axioms = [a.strip() for a in match[1].split(",")] if match else None
    rows.append({"declaration": declaration, "axioms": axioms,
                 "ok": axioms is not None and set(axioms) <= {"propext", "Classical.choice", "Quot.sound"}})
copies = []
for source in sorted(project.glob("*.lean")):
    copy = root / "repos/lehmer-lean/lean" / source.name
    copies.append({"file": source.name, "sha256": hashlib.sha256(source.read_bytes()).hexdigest(),
                   "copy_matches": copy.exists() and copy.read_bytes() == source.read_bytes()})
report = {"checked_utc": datetime.now(timezone.utc).isoformat(), "compile_exit_code": result.returncode,
          "declarations": rows, "source_copies": copies,
          "ok": result.returncode == 0 and all(r["ok"] for r in rows) and all(r["copy_matches"] for r in copies)}
(output / "lehmer-report.json").write_text(json.dumps(report, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
print(json.dumps({"ok": report["ok"], "declarations": len(rows), "matching_copies": sum(r["copy_matches"] for r in copies)}))
raise SystemExit(0 if report["ok"] else 1)
