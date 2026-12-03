"""Prepare a reviewable single-file patch without publishing anything."""
from pathlib import Path
import hashlib
import json

root = Path('D:/MathResearch')
rel = 'proofs/mo-181683.R2.H1.lean'
source = root/'repos/platform-repo/open-math-agents-main'/rel
data = source.read_bytes()
readiness = json.loads((root/'results/defect-proof-readiness.json').read_text(encoding='utf-8-sig'))
assert hashlib.sha256(data).hexdigest().upper() == readiness['sha256']
lines = data.decode('utf-8').splitlines(keepends=True)
assert lines[-1].endswith('\n')
patch = (f'diff --git a/{rel} b/{rel}\nnew file mode 100644\n'
         f'--- /dev/null\n+++ b/{rel}\n@@ -0,0 +1,{len(lines)} @@\n'
         + ''.join('+'+line for line in lines))
output = root/'results/mo-181683.R2.H1.patch'
output.write_text(patch, encoding='utf-8', newline='\n')
(root/'notes/defect-patch-check').mkdir(exist_ok=True)
print(json.dumps({'patch':str(output),'source_sha256':readiness['sha256'],
                  'added_lines':len(lines),'changed_files':1}))
