import concurrent.futures
import json
from pathlib import Path
from urllib.parse import quote
from platform_github_cli import github_request, WORKSPACE

pending=WORKSPACE/'repos/platform-pending-2026-12-03/proofs'
ids=sorted(p.stem for p in pending.glob('*.lean'))
pr_numbers=[133391,156994,155932,155913,138889,154413,150357,153613,176939,124407,154900,143380,143322]
tasks=[]
tasks.append(('upstream_branch',f'/repos/lefttosolve2/open-math-agents/branches/main'))
tasks.append(('fork_branch',f'/repos/Atlas-did/open-math-agents/branches/main'))
for id in ids:
    tasks.append(('target:'+id,f'/repos/lefttosolve2/open-math-agents/contents/proofs/{id}.lean?ref=main'))
for n in pr_numbers:
    tasks.append((f'pr:{n}',f'/repos/lefttosolve2/open-math-agents/pulls/{n}/files?per_page=100'))

def do(task):
    name,path=task
    status,data=github_request('GET',path)
    return name,{'status':status,'data':data}
results={}
with concurrent.futures.ThreadPoolExecutor(max_workers=4) as pool:
    for name,result in pool.map(do,tasks):
        results[name]=result
targets={f'proofs/{id}.lean' for id in ids}
for name,result in results.items():
    data=result['data']
    if name.startswith('pr:'):
        files=[f.get('filename') for f in data] if isinstance(data,list) else []
        overlap=sorted(targets.intersection(files))
        if overlap:
            print(json.dumps({'task':name,'status':result['status'],'exactTargetFiles':overlap},ensure_ascii=False),flush=True)
    elif name.startswith('target:'):
        print(json.dumps({'task':name,'status':result['status'],'sha':data.get('sha') if isinstance(data,dict) else None,'message':data.get('message') if isinstance(data,dict) else None},ensure_ascii=False),flush=True)
    elif name.endswith('_branch'):
        print(json.dumps({'task':name,'status':result['status'],'sha':data.get('commit',{}).get('sha') if isinstance(data,dict) else None,'message':data.get('message') if isinstance(data,dict) else None},ensure_ascii=False),flush=True)
(WORKSPACE/'results/platform-batch-duplicate-audit.json').write_text(json.dumps(results,ensure_ascii=False,indent=2),encoding='utf-8')
