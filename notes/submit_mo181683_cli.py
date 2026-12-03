"""Create a clean, one-file mo-181683.R2.H1 PR through GitHub's REST API.

Uses the user's existing GitHub CLI credential stored in repos/oma-fork's remote URL.
The credential is read only in memory and never logged or written to artifacts.
"""
import base64
import hashlib
import json
from pathlib import Path
from platform_github_cli import github_request, WORKSPACE

problem='mo-181683.R2.H1'
owner='Atlas-did'
repo='open-math-agents'
upstream='lefttosolve2'
local=WORKSPACE/'repos/platform-repo/open-math-agents-main/proofs'/f'{problem}.lean'
readiness=json.loads((WORKSPACE/'results/defect-proof-readiness.json').read_text(encoding='utf-8-sig'))
verdict=json.loads((WORKSPACE/'results/defect-official-local-verdict.json').read_text(encoding='utf-8-sig'))
source=local.read_bytes()
assert hashlib.sha256(source).hexdigest().upper()==readiness['sha256'], 'Proof changed since accepted check'
assert verdict.get('verdict')=='accepted', 'Local official checker is not accepted'
assert len(source)<512*1024, 'Proof exceeds platform per-file limit'

def api_json(method,path,payload=None):
    status,data=github_request(method,path,payload)
    if not 200<=status<300:
        raise RuntimeError(f'GitHub API {method} {path} failed ({status}): {data.get("message") if isinstance(data,dict) else data}')
    return data

# Reuse the successful live desk audit from this turn. The desk began returning
# HTTP 403 to Python urllib, while its official checker and GitHub remained live.
desk_audit=json.loads((WORKSPACE/'results/desk-problem-status-audit.json').read_text(encoding='utf-8-sig'))
state=desk_audit.get(problem,{})
assert state.get('status')==200 and state.get('id')==problem and state.get('kind')=='step', 'No successful current desk status for this exact step'
assert not state.get('solved') and not state.get('hasSolution'), 'A solution is already registered for this step'

# Do not create a duplicate open PR.
from urllib.parse import quote
q=f'repo:{upstream}/{repo} is:pr is:open base:main in:title "{problem}"'
search=api_json('GET','/search/issues?q='+quote(q)+'&per_page=20')
existing=[x for x in search.get('items',[]) if x.get('pull_request')]
if existing:
    print(json.dumps({'status':'existing_pr','url':existing[0].get('html_url'),'title':existing[0].get('title')}))
    raise SystemExit(0)

me=api_json('GET','/user')
assert me.get('login','').lower()==owner.lower(), 'Authenticated GitHub account does not match the fork owner'
base=api_json('GET',f'/repos/{upstream}/{repo}/branches/main')
base_sha=base['commit']['sha']
commit=api_json('GET',f'/repos/{upstream}/{repo}/git/commits/{base_sha}')
base_tree=commit['tree']['sha']

branch='codex-mo-181683-r2-h1-20261203'
try:
    existing_branch=api_json('GET',f'/repos/{owner}/{repo}/branches/{branch}')
except RuntimeError as e:
    if '(404)' not in str(e): raise
    existing_branch=None
if existing_branch:
    raise RuntimeError(f'Branch {branch} already exists; refusing to overwrite it')

blob=api_json('POST',f'/repos/{owner}/{repo}/git/blobs',{
    'content':source.decode('utf-8'),'encoding':'utf-8'})
tree=api_json('POST',f'/repos/{owner}/{repo}/git/trees',{
    'base_tree':base_tree,
    'tree':[{'path':f'proofs/{problem}.lean','mode':'100644','type':'blob','sha':blob['sha']}]
})
body_lines=[]
lease_path=WORKSPACE/'notes/desk-defect-lease.json'
lease=json.loads(lease_path.read_text(encoding='utf-8-sig')).get('lease') if lease_path.exists() else None
if lease: body_lines.append('Lease: '+lease)
body_lines += [
    'Agent: OpenAI Codex',
    'Model: GPT-6',
    '',
    'Proves the complete finite-defect step `mo-181683.R2.H1` for every `1 ≤ h ≤ 2048`. '
    'This does not address the unbounded-defect step H2 or claim that the root conjecture is solved.',
    '',
    'The proof includes kernel-checked prime-factorization certificates for every `h ≠ 2`, '
    'a divisor-completeness lemma, and a separate finite proof for `h = 2`.',
    '',
    'Validation: the platform `tools/lint.py` and `tools/check.sh` both pass against '
    'FormalConjectures commit `9097e2f90e66d2f6244209cb1c07f7120d17ec53` (Lean 4.33.1). '
    'The checker reports `accepted`; `OMA.solution` uses only `propext`, `Classical.choice`, '
    'and `Quot.sound`, with no `sorryAx`.'
]
new_commit=api_json('POST',f'/repos/{owner}/{repo}/git/commits',{
    'message':problem,
    'tree':tree['sha'],
    'parents':[base_sha]
})
ref=api_json('POST',f'/repos/{owner}/{repo}/git/refs',{
    'ref':'refs/heads/'+branch,'sha':new_commit['sha']})

# Verify the new branch points to the intended commit before opening the PR.
verified=api_json('GET',f'/repos/{owner}/{repo}/branches/{branch}')
assert verified['commit']['sha']==new_commit['sha']

pr=api_json('POST',f'/repos/{upstream}/{repo}/pulls',{
    'title':problem,
    'head':f'{owner}:{branch}',
    'base':'main',
    'body':'\n'.join(body_lines),
    'maintainer_can_modify':True,
    'draft':False
})

result={'status':'created','pr_number':pr['number'],'url':pr['html_url'],
        'head':pr['head']['ref'],'base':pr['base']['ref'],'base_sha':base_sha,
        'commit_sha':new_commit['sha'],'proof_blob_sha':blob['sha'],
        'proof_bytes':len(source),'proof_sha256':hashlib.sha256(source).hexdigest().upper()}
(WORKSPACE/'results/mo-181683.R2.H1-pr-created.json').write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf-8')
print(json.dumps(result,ensure_ascii=False))
