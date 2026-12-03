"""Build a one-proof commit on current upstream main and push it to the user's fork.

Uses a shallow, tree-filtered checkout and GitHub's existing Git credential. No
credential is emitted or persisted in this repository's .git/config.
"""
import hashlib,json,os,subprocess
from pathlib import Path
from platform_github_cli import WORKSPACE

repo=WORKSPACE/'repos/platform-verify'
proof=WORKSPACE/'repos/platform-repo/open-math-agents-main/proofs/mo-181683.R2.H1.lean'
readiness=json.loads((WORKSPACE/'results/defect-proof-readiness.json').read_text(encoding='utf-8-sig'))
verdict=json.loads((WORKSPACE/'results/defect-official-local-verdict.json').read_text(encoding='utf-8-sig'))
source=proof.read_bytes(); digest=hashlib.sha256(source).hexdigest().upper()
assert digest==readiness['sha256'] and verdict.get('verdict')=='accepted'
assert len(source)<512*1024
branch='codex-mo-181683-r2-h1-20261203'
remote= subprocess.check_output(['git','-C',str(WORKSPACE/'repos/oma-fork'),'config','--get','remote.origin.url'],text=True).strip()

def env_base():
    e=os.environ.copy(); e['HOME']=str(WORKSPACE/'.git-home'); e['GIT_CONFIG_GLOBAL']=str(WORKSPACE/'.git-home/.gitconfig')
    e['GIT_CONFIG_COUNT']='0';e['GIT_TERMINAL_PROMPT']='0';e['GCM_INTERACTIVE']='Never'
    return e

def git(args,input=None,extra_env=None):
    e=env_base()
    if extra_env:e.update(extra_env)
    p=subprocess.run(['git','-C',str(repo),*args],input=input,stdout=subprocess.PIPE,stderr=subprocess.PIPE,env=e)
    if p.returncode:
        msg=p.stderr.decode('utf-8','replace')[-1600:]
        raise RuntimeError('git '+args[0]+' failed: '+msg)
    return p.stdout

# Get a fresh single commit without downloading the large repository's blobs.
git(['-c','protocol.version=2','-c','http.version=HTTP/1.1','fetch','--depth=1','--filter=tree:0','--no-tags','upstream','main'])
base=git(['rev-parse','FETCH_HEAD']).decode().strip()
root_tree=git(['rev-parse',base+'^{tree}']).decode().strip()
if git(['cat-file','-e',base+':reductions/mo-181683.R2.lean'],extra_env=None) is None:
    raise RuntimeError('required reduction not present on official main')

# The pre-checkout tree is a partial clone. Read only root and proofs directory
# trees, preserving every existing proof entry while adding this single file.
def parse_tree(raw):
    rows=[]
    for item in raw.split(b'\0'):
        if not item:continue
        meta,name=item.split(b'\t',1)
        mode,typ,sha=meta.split(b' ',2)
        rows.append([mode,typ,sha,name])
    return rows
def serialize(rows):
    rows=sorted(rows,key=lambda r:r[3])
    return b''.join(b' '.join(row[:3])+b'\t'+row[3]+b'\0' for row in rows)
root_rows=parse_tree(git(['ls-tree','-z',root_tree]))
proof_row=next((r for r in root_rows if r[3]==b'proofs' and r[1]==b'tree'),None)
if proof_row is None:raise RuntimeError('upstream root tree has no proofs directory')
proof_tree=proof_row[2].decode()
entries=parse_tree(git(['ls-tree','-z',proof_tree]))
name=proof.name.encode()
if any(row[3]==name for row in entries):raise RuntimeError('proof already exists on official main')
blob=git(['hash-object','-w','--stdin'],input=source).decode().strip()
entries.append([b'100644',b'blob',blob.encode(),name])
new_proof_tree=git(['mktree','--missing','-z'],input=serialize(entries)).decode().strip()
for row in root_rows:
    if row[3]==b'proofs':row[2]=new_proof_tree.encode()
new_root=git(['mktree','--missing','-z'],input=serialize(root_rows)).decode().strip()
commit=git(['-c','user.name=Atlas-did','-c','user.email=250832632+Atlas-did@users.noreply.github.com',
            'commit-tree',new_root,'-p',base,'-m','mo-181683.R2.H1']).decode().strip()
git(['update-ref','refs/heads/'+branch,commit])

exists=subprocess.run(['git','-c','credential.helper=','-c','http.version=HTTP/1.1','ls-remote',remote,'refs/heads/'+branch],
    stdout=subprocess.PIPE,stderr=subprocess.PIPE,env=env_base())
if exists.returncode:raise RuntimeError('Could not check fork branch before push: '+exists.stderr.decode('utf-8','replace')[-600:])
if exists.stdout.strip():raise RuntimeError('Fork branch already exists; refusing to overwrite')
push_env=env_base();push_env.update({'GIT_CONFIG_COUNT':'1','GIT_CONFIG_KEY_0':'remote.publish.url','GIT_CONFIG_VALUE_0':remote})
p=subprocess.run(['git','-C',str(repo),'push','publish',f'refs/heads/{branch}:refs/heads/{branch}'],stdout=subprocess.PIPE,stderr=subprocess.PIPE,env=push_env)
if p.returncode:raise RuntimeError('push failed: '+p.stderr.decode('utf-8','replace')[-1800:])
check=subprocess.run(['git','-c','credential.helper=','-c','http.version=HTTP/1.1','ls-remote',remote,'refs/heads/'+branch],
    stdout=subprocess.PIPE,stderr=subprocess.PIPE,env=env_base())
if check.returncode:raise RuntimeError('push verification failed')
remote_sha=check.stdout.decode().split()[0]
assert remote_sha==commit, 'remote branch SHA differs from prepared commit'
result={'status':'pushed','branch':branch,'base_sha':base,'commit_sha':commit,'blob_sha':blob,
        'proof_sha256':digest,'proof_bytes':len(source),'upstreamProofTreeEntries':len(entries)}
(WORKSPACE/'results/mo-181683.R2.H1-push.json').write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf-8')
print(json.dumps(result,ensure_ascii=False))
