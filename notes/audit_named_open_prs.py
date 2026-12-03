import json,time
from pathlib import Path
from platform_github_cli import github_request, WORKSPACE
prs={'oeis-a204844.R1.H1':[133391], 'oeis-a101183.R1.H1':[156994,155932,155913],
     'oeis-a182049.R1.H1':[138889], 'oeis-a188861.R1.H1':[154413],
     'oeis-a216539.R1.H1':[150357], 'oeis-a258173.R1.H1':[153613],
     'oeis-a369831.R1.H1':[176939,124407], 'oeis-a362018.R1.H1':[154900],
     'oeis-a307542.R1.H1':[143380,143322]}
result={}
for problem,nums in prs.items():
    for number in nums:
        status,data=github_request('GET',f'/repos/lefttosolve2/open-math-agents/pulls/{number}/files?per_page=100')
        paths=[x.get('filename') for x in data] if isinstance(data,list) else []
        hit=f'proofs/{problem}.lean' in paths
        row={'status':status,'filesCount':len(paths),'containsExactProofPath':hit,'message':data.get('message') if isinstance(data,dict) else None}
        result[str(number)]=row
        print(json.dumps({'problem':problem,'pr':number,**row},ensure_ascii=False),flush=True)
        time.sleep(0.35)
(WORKSPACE/'results/platform-named-open-pr-file-audit.json').write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf-8')
