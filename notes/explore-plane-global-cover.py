"""Bounded MILP exploration; solver output is NOT a formal proof certificate."""
import json
from itertools import combinations
from pathlib import Path
import numpy as np
from scipy.sparse import coo_matrix
from scipy.optimize import milp, Bounds, LinearConstraint

E = list(combinations(range(8), 2))
C = [e for i, e in enumerate(E) if not 0x35A5807 >> i & 1]
rows = [e for e in combinations(range(16), 2) if not set(C[e[0]]) & set(C[e[1]])]
ridx = {e: i for i, e in enumerate(rows)}
fixed = [({2, 4, 7}, [(1, 5), (2, 7)]),
         ({3, 5, 6}, [(0, 4), (3, 6)]),
         ({0, 1}, [(8, 13), (9, 15), (10, 12), (11, 14)])]
covered = set()
for i in range(16):
    lines = list(C[i]) + [8 + j for j, edge in enumerate(rows) if i in edge]
    covered.update(combinations(sorted(lines), 2))
for a, b in fixed:
    lines = list(a) + [8 + ridx[e] for e in b]
    covered.update(combinations(sorted(lines), 2))
needed = [e for e in combinations(range(80), 2) if e not in covered]
constraint_index = {e: i for i, e in enumerate(needed)}
options = json.loads(Path('notes/plane-leaf-options.json').read_text())
rr, cc = [], []
for col, (top, edges) in enumerate(options):
    lines = top + [8 + j for j in edges]
    for edge in combinations(sorted(lines), 2):
        assert edge in constraint_index
        rr.append(constraint_index[edge])
        cc.append(col)
matrix = coo_matrix((np.ones(len(rr)), (rr, cc)),
                    shape=(len(needed), len(options))).tocsc()
print(json.dumps({'variables': len(options), 'constraints': len(needed),
                  'nonzero_entries': len(rr), 'time_limit_seconds': 45}), flush=True)
result = milp(np.zeros(len(options)), integrality=np.ones(len(options)),
              bounds=Bounds(0, 1), constraints=LinearConstraint(matrix, 1, 1),
              options={'time_limit': 45, 'mip_rel_gap': 0.0})
summary = {'status': int(result.status), 'message': result.message,
           'mip_node_count': getattr(result, 'mip_node_count', None),
           'has_solution': result.x is not None,
           'formal_certificate': False}
if result.x is not None:
    chosen = [options[i] for i, x in enumerate(result.x) if x > .5]
    summary['chosen_point_count'] = len(chosen)
    Path('notes/plane-cover-model.json').write_text(json.dumps(chosen), encoding='utf-8')
Path('notes/plane-global-exploration.json').write_text(json.dumps(summary, indent=2), encoding='utf-8')
print(json.dumps(summary, indent=2), flush=True)
