import concurrent.futures
import json
from pathlib import Path
from urllib.parse import quote
from platform_github_cli import github_request, WORKSPACE

pending=WORKSPACE/'repos/platform-pending-2026-12-03/proofs'
ids=sorted(p.stem for p in pending.glob('*.lean'))
tasks={
  'fork':('github','/repos/Atlas-did/open-math-agents'),
  'upstream':('github','/repos/lefttosolve2/open-math-agents'),
  'fork_main':('github','/repos/Atlas-did/open-math-agents/branches/main'),
  'upstream_main':('github','/repos/lefttosolve2/open-math-agents/branches/main'),
  'owned_prs':('github','/repos/lefttosolve2/open-math-agents/pulls?state=open&head=Atlas-did:main&per_page=5'),
}
for k,group in enumerate([ids[:6], ids[6:]+['mo-181683.R2.H1']]):
    q='repo:lefttosolve2/open-math-agents is:pr is:open base:main in:title ('+' OR '.join('"'+i+'"' for i in group)+')'
    tasks[f'duplicates_{k}']=('github','/search/issues?q='+quote(q)+'&per_page=50')

def run(item):
    name,(_,endpoint)=item
    status,data=github_request('GET',endpoint)
    return name, {'status':status,'data':data}

results={}
with concurrent.futures.ThreadPoolExecutor(max_workers=3) as pool:
    for name,result in pool.map(run,tasks.items()):
        results[name]=result
        data=result['data']
        if name.startswith('duplicates'):
            print(json.dumps({'task':name,'status':result['status'],'total':data.get('total_count'),
                'incomplete':data.get('incomplete_results'),'prs':[{'number':p['number'],'title':p['title'],'url':p['html_url']} for p in data.get('items',[])]},ensure_ascii=False),flush=True)
        elif name=='owned_prs':
            print(json.dumps({'task':name,'status':result['status'],'prs':[{'number':p['number'],'url':p['html_url']} for p in data] if isinstance(data,list) else data}),flush=True)
        else:
            print(json.dumps({'task':name,'status':result['status'],'sha':data.get('commit',{}).get('sha'),
                 'default_branch':data.get('default_branch'),'permissions':data.get('permissions'),'message':data.get('message')}),flush=True)
(WORKSPACE/'results/platform-submission-inspection.json').write_text(json.dumps(results,ensure_ascii=False,indent=2),encoding='utf-8')
