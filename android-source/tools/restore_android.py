#!/usr/bin/env python3
"""Restore the editable Android tree using the owner's exact signed 0.66 as runtime input.
No network, keys, signing, GitHub access or APK output are performed by this script.
"""
import argparse
import hashlib
import json
from pathlib import Path,PurePosixPath
from zipfile import ZipFile

ROOT=Path(__file__).resolve().parents[1]
M=json.loads((ROOT/'package-inventory.json').read_text(encoding='utf-8'))
def sha(d):return hashlib.sha256(d).hexdigest()
def safe(s):
    p=PurePosixPath(s)
    if p.is_absolute() or '..' in p.parts or '\\' in s:raise ValueError('Unsafe path in package')
    return p

def verify_source():
    sources=M['sources']
    for n,h in sources.items():
        p=ROOT/safe(n)
        if not p.is_file() or sha(p.read_bytes())!=h:raise SystemExit('Source verification failed: '+n)
    print(f"Checked {len(sources)} migrated source files against the migration snapshot.")

def restore(base,out):
    if out.exists():raise SystemExit('Output directory must not already exist.')
    if sha(base.read_bytes())!=M['base_apk_sha256']:raise SystemExit('Use the original signed Mushafi 0.66 release, not a different APK.')
    with ZipFile(base) as z:
        files=[x.filename for x in z.infolist() if not x.is_dir()]
        if sorted(files)!=sorted(M['entries']):raise SystemExit('Unexpected base package contents.')
        prepared={}
        for n,meta in M['entries'].items():
            safe(n);b=z.read(n)
            if sha(b)!=meta['base_sha256']:raise SystemExit('Bad base member: '+n)
            if meta.get('repo_file'):b=(ROOT/safe(meta['repo_file'])).read_bytes()
            if sha(b)!=meta['migration_sha256']:raise SystemExit('Changed source member: '+n+'. Keep the migrated revision as a baseline before editing.')
            prepared[n]=b
        for n,b in prepared.items():
            p=out/safe(n);p.parent.mkdir(parents=True,exist_ok=True);p.write_bytes(b)
        assert len(prepared)==len([x for x in out.rglob('*') if x.is_file()])
        print(f'Restored {len(prepared)} verified members in {out}. This is a directory, not an APK.')

if __name__=='__main__':
    ap=argparse.ArgumentParser(description=__doc__);ap.add_argument('--base',type=Path);ap.add_argument('--out',type=Path);args=ap.parse_args()
    if bool(args.base)!=bool(args.out):ap.error('Use --base and --out together.')
    verify_source()
    if args.base:restore(args.base,args.out)
