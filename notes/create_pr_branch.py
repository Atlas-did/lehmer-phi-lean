"""Create a clean fork branch at the current official main commit."""
import json
from pathlib import Path
from platform_github_cli import github_request,WORKSPACE
owner='Atlas-did'; repo='open-math-agents'; upstream='lefttosolve2'; branch='codex-mo-181683-r2-h1-20261203'
fork,fd=github_request('GET',f'/repos/{owner}/{repo}/branches/main')
up,ud=github_request('GET',f'/repos/{upstream}/{repo}/branches/main')
if fork!=200 or up!=200:
 print(json.dumps({'status':'read_failed','fork':fork,'upstream':up})); raise SystemExit(1)
sha=ud['commit']['sha']
existing,ed=github_request('GET',f'/repos/{owner}/{repo}/git/ref/heads/{branch}')
if existing==200:
 print(json.dumps({'status':'branch_exists','branch':branch,'sha':ed.get('object',{}).get('sha'),'fork_main':fd['commit']['sha'],'upstream_main':sha})); raise SystemExit(2)
if existing!=404:
 print(json.dumps({'status':'branch_check_failed','http':existing})); raise SystemExit(1)
status,data=github_request('POST',f'/repos/{owner}/{repo}/git/refs',{'ref':'refs/heads/'+branch,'sha':sha})
result={'status':status,'branch':branch,'expected_sha':sha,'message':data.get('message') if isinstance(data,dict) else None}
if 200<=status<300:
 check,ref=github_request('GET',f'/repos/{owner}/{repo}/git/ref/heads/{branch}')
 result.update({'verify_status':check,'actual_sha':ref.get('object',{}).get('sha') if isinstance(ref,dict) else None})
Path(WORKSPACE/'results/platform-pr-branch-create.json').write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf-8')
print(json.dumps(result,ensure_ascii=False))
if not 200<=status<300 or result.get('actual_sha')!=sha: raise SystemExit(1)
