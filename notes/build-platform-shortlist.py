"""Build an offline, evidence-labelled view of the two read-only platform snapshots."""
import json
from pathlib import Path

notes = Path(__file__).resolve().parent
snapshots = [notes / 'known-unsolved-number-theory.json',
             notes / 'known-unsolved-number-theory-page2.json']
records = {}
sources = []
for path in snapshots:
    data = json.loads(path.read_text(encoding='utf-8-sig'))
    sources.append({'file': str(path), 'url': data['url'],
                    'queriedAt': data['queriedAt'], 'reportedTotal': data['total'],
                    'returnedCount': len(data['items'])})
    for item in data['items']:
        records[item['id']] = dict(item)

# These annotations are evidence from this session, not automated difficulty estimates.
annotations = {
    'oeis-a003185': ('substantial_missing_theory',
                    'Exact target includes finrank of level-96 cusp forms; not just polynomial arithmetic.'),
    'oeis-a063535': ('status_requires_review',
                    'Statement docstring says the AM-GM argument proves only one inclusion; full equivalence remains open.'),
    'oeis-a389614': ('unfaithful_target',
                    'Target expands the defining formula; the source asks about a geometric maximum.'),
    'oeis-a327035': ('unfaithful_target',
                    'Target only states nonnegativity of a natural number, not the Fibonacci maximum/minimum property.'),
    'mse-122690': ('competing_proof_confirmed',
                   'PR 161570 is open against main and adds exactly proofs/mse-122690.lean.'),
    'mse-4782732': ('possible_competing_proofs',
                   'Exact-title open PRs include 173169 and 171483; file listing for 173169 returned HTTP 500.'),
    'mse-698138': ('possible_competing_proofs',
                  'Exact-title open PRs include 157865 and 157583; file listing for 157865 returned HTTP 500.'),
    'mse-2271294': ('possible_competing_proofs',
                   'Exact-title open PRs include 156622 and 156146; file listing for 156622 returned HTTP 500.'),
    'mo-506109': ('possible_competing_proofs',
                  'Five open title matches, including PR 183330 (open, main, one changed file); file listing returned HTTP 500.'),
    'mo-452461': ('possible_competing_proofs',
                  'Four exact-title open PRs; exact changed paths were not independently confirmed.'),
    'mo-435725': ('possible_competing_proofs',
                  'Three exact-title open PRs; exact changed paths were not independently confirmed.'),
    'Erdos697.erdos_697.variants.delta_lt': ('possible_competing_proofs',
                  'Two exact-title open PRs, 72968 and 14467; exact changed paths not checked.'),
    'mo-68595': ('documented_proof_with_open_pr',
                 'Accepted source answer 516467 links Grinberg-edited proof; PR 176432 is open against main with one changed file. Raw proof fetch hit HTTP 429; not compiled here.'),
}

repo = notes.parent / 'repos/platform-repo/open-math-agents-main'
for pid, record in records.items():
    source = repo / 'statements' / (pid + '.lean')
    record['localStatementFile'] = str(source) if source.exists() else None
    category, evidence = annotations.get(pid, ('not_individually_reviewed', None))
    record['assessment'] = category
    record['evidence'] = evidence

output = {
    'scope': 'Known, unsolved number-theory roots returned by the platform query; not all individually reviewed.',
    'sources': sources, 'uniqueCount': len(records),
    'annotationPolicy': 'No absence-of-PR claim follows from an unavailable or incomplete GitHub response.',
    'items': list(records.values()),
}
outpath = notes / 'platform-shortlist-assessed.json'
outpath.write_text(json.dumps(output, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print(json.dumps({'uniqueCount': len(records), 'annotatedCount': len(annotations),
                  'unreviewedCount': sum(r['assessment'] == 'not_individually_reviewed'
                                        for r in records.values()),
                  'output': str(outpath)}, ensure_ascii=False))
