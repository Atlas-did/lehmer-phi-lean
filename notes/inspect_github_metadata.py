import json, time
from platform_github_cli import github_request, WORKSPACE

paths=[
 '/repos/lefttosolve2/open-math-agents/branches/main',
 '/repos/lefttosolve2/open-math-agents/contents/reductions/oeis-a389835.R1.lean?ref=main',
 '/repos/lefttosolve2/open-math-agents/contents/reductions/mo-181683.R2.lean?ref=main',
 '/search/issues?q=repo%3Alefttosolve2%2Fopen-math-agents+is%3Apr+is%3Aopen+base%3Amain+in%3Atitle+mo-181683.R2.H1&per_page=10',
 '/search/issues?q=repo%3Alefttosolve2%2Fopen-math-agents+is%3Apr+is%3Aopen+base%3Amain+in%3Atitle+oeis-a389835.R1.H1&per_page=10',
 '/repos/lefttosolve2/open-math-agents/pulls/85213',
 '/repos/Atlas-did/open-math-agents/branches/main',
]
out={}
for p in paths:
 status,data=github_request('GET',p)
 row={'status':status,'message':data.get('message') if isinstance(data,dict) else None}
 if isinstance(data,dict):
  for key in ('path','sha','size','state','merged','merged_at','merge_commit_sha','html_url','default_branch'):
   if key in data: row[key]=data[key]
  if isinstance(data.get('commit'),dict):
   row['commit_sha']=data['commit'].get('sha')
   row['tree_sha']=data['commit'].get('commit',{}).get('tree',{}).get('sha')
 out[p]=row
 print(json.dumps({p:row},ensure_ascii=False),flush=True)
 time.sleep(1)
(WORKSPACE/'results/platform-github-metadata-audit.json').write_text(json.dumps(out,ensure_ascii=False,indent=2),encoding='utf-8')
