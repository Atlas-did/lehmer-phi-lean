"""Sync the user's fork default branch to upstream before making a minimal PR."""
import json
from pathlib import Path
from platform_github_cli import github_request,WORKSPACE

owner='Atlas-did'; repo='open-math-agents'; upstream='lefttosolve2'
fork=github_request('GET',f'/repos/{owner}/{repo}')
if not 200<=fork[0]<300: raise SystemExit(json.dumps({'step':'read_fork','status':fork[0],'message':fork[1].get('message')}))
assert fork[1].get('fork') is True and fork[1].get('parent',{}).get('full_name','').lower()==f'{upstream}/{repo}'.lower(), 'Fork lineage changed; stopping before sync'
default=fork[1].get('default_branch') or 'main'
before=github_request('GET',f'/repos/{owner}/{repo}/branches/{default}')
upstream_before=github_request('GET',f'/repos/{upstream}/{repo}/branches/{default}')
if not 200<=before[0]<300 or not 200<=upstream_before[0]<300:
    raise SystemExit(json.dumps({'step':'read_branches','fork_status':before[0],'upstream_status':upstream_before[0]}))
before_sha=before[1]['commit']['sha']; upstream_sha=upstream_before[1]['commit']['sha']
if before_sha==upstream_sha:
    data={'status':'already_synced','branch':default,'sha':before_sha}
else:
    code,result=github_request('POST',f'/repos/{owner}/{repo}/merge-upstream',{'branch':default})
    data={'status':code,'branch':default,'before':before_sha,'upstream_before':upstream_sha,
          'merge_type':result.get('merge_type') if isinstance(result,dict) else None,
          'base_branch':result.get('base_branch') if isinstance(result,dict) else None,
          'message':result.get('message') if isinstance(result,dict) else None}
    if not 200<=code<300:
        print(json.dumps(data,ensure_ascii=False)); raise SystemExit(1)
    after=github_request('GET',f'/repos/{owner}/{repo}/branches/{default}')
    data['after_status']=after[0]
    data['after_sha']=after[1].get('commit',{}).get('sha') if isinstance(after[1],dict) else None
    if not 200<=after[0]<300: raise SystemExit(json.dumps(data,ensure_ascii=False))
Path(WORKSPACE/'results/fork-sync-before-pr.json').write_text(json.dumps(data,ensure_ascii=False,indent=2),encoding='utf-8')
print(json.dumps(data,ensure_ascii=False))
