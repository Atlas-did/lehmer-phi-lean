"""Exact necessary-condition search for the assigned plane leaf, not a Lean proof."""
import json
from pathlib import Path
from itertools import combinations
from collections import Counter
from functools import lru_cache

E = list(combinations(range(8), 2))
C = [e for i, e in enumerate(E) if not 0x35A5807 >> i & 1]
rows = [e for e in combinations(range(16), 2) if not set(C[e[0]]) & set(C[e[1]])]
ridx = {e: i for i, e in enumerate(rows)}


def bitset(xs):
    return sum(1 << x for x in xs)


fixed = [(frozenset({2, 4, 7}), bitset(ridx[e] for e in [(1, 5), (2, 7)])),
         (frozenset({3, 5, 6}), bitset(ridx[e] for e in [(0, 4), (3, 6)])),
         (frozenset({0, 1}), bitset(ridx[e] for e in [(8, 13), (9, 15), (10, 12), (11, 14)]))]
options = [(frozenset(a), bitset(b)) for a, b in
           json.loads(Path('notes/plane-leaf-options.json').read_text())]
doubles = {}
singles = {a: [] for a in range(8)}
for top, b in options:
    if len(top) == 2:
        doubles.setdefault(top, []).append(b)
    if len(top) == 1:
        singles[next(iter(top))].append(b)
targets = {a: bitset(i for i, (u, v) in enumerate(rows) if a not in C[u] and a not in C[v])
           for a in range(8)}
stats = Counter()
survivors = []


def compatible(x, y):
    a, b = x
    c, d = y
    return len(a & c) + (b & d).bit_count() <= 1


def has_cover(target, choices):
    by_row = {}
    for choice in choices:
        for i in range(72):
            if choice >> i & 1:
                by_row.setdefault(i, []).append(choice)

    @lru_cache(None)
    def rec(remaining):
        if not remaining:
            return True
        best = None
        for i in range(72):
            if remaining >> i & 1:
                available = [c for c in by_row.get(i, []) if c & remaining == c]
                if not available:
                    return False
                if best is None or len(available) < len(best):
                    best = available
        return any(rec(remaining ^ c) for c in best)

    return rec(target)


def analyze(known):
    stats['complete_double_assignments'] += 1
    for a in range(8):
        target = targets[a]
        for top, edges in known:
            if a in top:
                target &= ~edges
        choices = [b for b in singles[a] if b & target == b and
                   all(compatible((frozenset({a}), b), x) for x in known)]
        if not has_cover(target, choices):
            stats[f'failed_top_{a}'] += 1
            return
    stats['passed_all_single_line_checks'] += 1
    survivors.append([(sorted(a), b) for a, b in known[3:]])


groups = sorted(doubles)


def search(index, known):
    if index == len(groups):
        analyze(known)
        return
    top = groups[index]
    for b in doubles[top]:
        point = (top, b)
        if all(compatible(point, x) for x in known):
            search(index + 1, known + [point])
        else:
            stats['incompatible_double_choices'] += 1


search(0, fixed)
result = {'stats': dict(stats), 'survivors': survivors}
Path('notes/plane-double-exploration.json').write_text(json.dumps(result, indent=2), encoding='utf-8')
print(json.dumps({'stats': dict(stats), 'first_survivor': survivors[:1]}, indent=2))
