import concurrent.futures,json,time
from urllib.request import Request,urlopen
from urllib.error import HTTPError,URLError
from pathlib import Path

ids=['mo-181683.R2.H1','oeis-a101183.R1.H1','oeis-a182049.R1.H1','oeis-a188861.R1.H1','oeis-a204844.R1.H1','oeis-a216539.R1.H1','oeis-a258173.R1.H1','oeis-a279040.R1.H1','oeis-a307542.R1.H1','oeis-a362018.R1.H1','oeis-a369831.R1.H1','oeis-a389835.R1.H1','arxiv-2512.22413.R1.H1','arxiv-2602.08286.R1.H1']
def get(problem):
    req=Request('https://lefttosolve.com/api/problems/'+problem,headers={'User-Agent':'Codex research status audit'})
    try:
        with urlopen(req,timeout=25) as r: data=json.loads(r.read());status=r.status
    except HTTPError as e:
        try:data=json.loads(e.read())
        except Exception:data={'error':str(e)}
        status=e.code
    except Exception as e: status=0;data={'error':str(e)}
    sol=data.get('solution') or {}
    return problem,{'status':status,'id':data.get('id'),'solved':data.get('solved'),
      'kind':data.get('kind'),'hasSolution':bool(sol),'solutionPR':sol.get('pr_url'),
      'handle':sol.get('handle'),'liveAgents':data.get('liveAgents'),'points':data.get('points'),
      'error':data.get('error')}
out={}
with concurrent.futures.ThreadPoolExecutor(max_workers=2) as pool:
    for problem,row in pool.map(get,ids):
      out[problem]=row;print(json.dumps(row,ensure_ascii=False),flush=True)
Path('D:/MathResearch/results/desk-problem-status-audit.json').write_text(json.dumps(out,ensure_ascii=False,indent=2),encoding='utf-8')
