"""GitHub REST client using the user's existing task-repository Git credential.

Never prints the credential or a credential-bearing remote URL.
"""
import argparse
import base64
import json
from pathlib import Path
import subprocess
import urllib.error
import urllib.parse
import urllib.request

WORKSPACE = Path('D:/MathResearch')

def github_request(method, endpoint, payload=None):
    if not endpoint.startswith('/') or '://' in endpoint:
        raise ValueError('Expected a GitHub API endpoint path')
    remote = subprocess.check_output([
        'git', '-C', str(WORKSPACE/'repos/oma-fork'), 'config',
        '--get', 'remote.origin.url'], text=True).strip()
    parsed = urllib.parse.urlsplit(remote)
    if parsed.hostname != 'github.com' or parsed.scheme != 'https':
        raise RuntimeError('Configured credential is not for GitHub HTTPS')
    username = urllib.parse.unquote(parsed.username or '')
    password = urllib.parse.unquote(parsed.password or '')
    token = password if password and password != 'x-oauth-basic' else username
    if not token:
        raise RuntimeError('No existing GitHub credential in task repository')
    data = None if payload is None else json.dumps(payload, ensure_ascii=False).encode('utf-8')
    req = urllib.request.Request('https://api.github.com'+endpoint, data=data, method=method,
        headers={'Authorization':'Bearer '+token, 'Accept':'application/vnd.github+json',
                 'X-GitHub-Api-Version':'2022-11-28', 'User-Agent':'Atlas-did-research-submission',
                 'Content-Type':'application/json; charset=utf-8'})
    try:
        with urllib.request.urlopen(req, timeout=45) as response:
            raw = response.read()
            return response.status, json.loads(raw) if raw else None
    except urllib.error.HTTPError as exc:
        raw = exc.read().decode('utf-8', errors='replace')
        try:
            detail = json.loads(raw)
        except ValueError:
            detail = {'message':raw[:500]}
        # GitHub error messages should not contain credentials; redact anyway.
        clean = json.dumps(detail, ensure_ascii=False).replace(token, '[redacted]')
        return exc.code, json.loads(clean)

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('method')
    parser.add_argument('endpoint')
    parser.add_argument('--payload-file')
    parser.add_argument('--output')
    args=parser.parse_args()
    payload = json.loads(Path(args.payload_file).read_text(encoding='utf-8-sig')) if args.payload_file else None
    status, result=github_request(args.method, args.endpoint, payload)
    if args.output:
        Path(args.output).write_text(json.dumps({'status':status, 'data':result}, ensure_ascii=False, indent=2),encoding='utf-8')
        print(json.dumps({'status':status, 'output':args.output}))
    else:
        print(json.dumps({'status':status, 'data':result}, ensure_ascii=False))
    raise SystemExit(0 if 200 <= status < 300 else 1)

if __name__ == '__main__':
    main()
