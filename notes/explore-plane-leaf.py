"""Exact finite exploration only; this is not a Lean proof or platform acceptance."""
from itertools import combinations
from collections import Counter
import json
from pathlib import Path

E = list(combinations(range(8), 2))
mask = 0x35A5807
C = [e for i, e in enumerate(E) if not (mask >> i & 1)]
rows = [e for e in combinations(range(16), 2) if not set(C[e[0]]) & set(C[e[1]])]
row_index = {e: i for i, e in enumerate(rows)}
fixed = [({2, 4, 7}, {(1, 5), (2, 7)}),
         ({3, 5, 6}, {(0, 4), (3, 6)}),
         ({0, 1}, {(8, 13), (9, 15), (10, 12), (11, 14)})]
fixed_rows = [{row_index[e] for e in edges} for _, edges in fixed]
adj = {i: {j for j in range(16) if tuple(sorted((i, j))) in row_index}
       for i in range(16)}
covered = set()
for r in fixed_rows:
    covered.update(combinations(sorted(r), 2))
initial = len(covered)
counts = Counter()
examples = {}
all_options = []


def visit(vertices, chosen, hits, top):
    if not vertices:
        counts[len(top)] += 1
        key = (tuple(sorted(top)), tuple(sorted(chosen)))
        all_options.append(key)
        for pair in combinations(sorted(chosen), 2):
            covered.add(pair)
            examples.setdefault(pair, key)
        return
    v = min(vertices)
    rest = vertices - {v}
    for w in sorted(rest & adj[v]):
        rid = row_index[tuple(sorted((v, w)))]
        newhits = [hits[i] + (rid in fixed_rows[i]) for i in range(3)]
        limits = [0 if top & known else 1 for known, _ in fixed]
        if any(hit > limit for hit, limit in zip(newhits, limits)):
            continue
        visit(rest - {w}, chosen + [rid], newhits, top)


for size in range(3):
    for tup in combinations(range(8), size):
        top = set(tup)
        if any(len(top & known) > 1 for known, _ in fixed):
            continue
        if any(not (mask >> E.index(edge) & 1) for edge in combinations(tup, 2)):
            continue
        vertices = {i for i, e in enumerate(C) if not set(e) & top}
        visit(vertices, [], [0, 0, 0], top)

unsupported = [(i, j) for i, j in combinations(range(72), 2)
               if not set(rows[i]) & set(rows[j]) and (i, j) not in covered]
result = {"allowed_rows": len(rows), "known_pairs": initial,
          "candidate_point_counts": dict(counts),
          "unsupported_count": len(unsupported),
          "unsupported_first": [{"row_indices": [i, j], "edges": [rows[i], rows[j]]}
                                for i, j in unsupported[:20]]}
Path('notes/plane-leaf-exploration.json').write_text(json.dumps(result, indent=2), encoding='utf-8')
Path('notes/plane-leaf-options.json').write_text(json.dumps(all_options), encoding='utf-8')
print(json.dumps(result, indent=2))
