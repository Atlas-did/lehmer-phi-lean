"""Generate untrusted witnesses; Lean checks factor primality, completeness, and tests."""
import json
from pathlib import Path
from sympy import factorint, divisors

root = Path('D:/MathResearch')
target = root/'lean/formal-conjectures/formal-conjectures-main'
lines = ['import DefectCertificate', 'open DefectCertificate',
         'set_option maxRecDepth 100000', 'set_option maxHeartbeats 2000000']
stats = {'h_count': 0, 'divisor_count': 0, 'surviving_first_filters': 0, 'counterexamples': []}
for h in range(1, 2049):
    if h == 2:
        continue
    n = abs(h**4-16)
    fs = [(int(p),int(e)) for p,e in factorint(n).items()]
    ds = divisors(n)
    stats['h_count'] += 1
    stats['divisor_count'] += len(ds)
    for a in ds:
        if a >= h+4 and (a-h)%2 == 0:
            d = (a-h)//2
            if (h**4-81)%(3*d+h) == 0:
                stats['surviving_first_filters'] += 1
                if (d**4-1)%(4*(3*d+h)**2*(2*d+h)) == 0:
                    stats['counterexamples'].append([h,d])
    literal = '['+', '.join(f'({p},{e})' for p,e in fs)+']'
    lines += [f'theorem defect_check_{h} : Check {h} {literal} := by',
              '  refine ⟨?_, ?_, ?_⟩', '  · norm_num [value]',
              '  · norm_num [valid]', '  · decide', '']
(target/'DefectCertificateData.lean').write_text('\n'.join(lines),encoding='utf-8')
(root/'notes/defect-certificate-stats.json').write_text(json.dumps(stats,indent=2),encoding='utf-8')
print(json.dumps(stats))
