#!/usr/bin/env python3
"""Prepare an unsigned Android package from an already restored local project directory.
Nothing is signed or uploaded. With --verify-only no APK is produced.
"""
from pathlib import Path,PurePosixPath
from struct import unpack_from,pack_into
from zipfile import ZipFile,ZIP_DEFLATED,ZIP_STORED
import argparse,hashlib,json,re

R=Path(__file__).resolve().parents[1]
M=json.loads((R/'package-inventory.json').read_text(encoding='utf-8'))
def sha(b):return hashlib.sha256(b).hexdigest()
def patch_version(old,code,name):
    m=bytearray(old)
    typ,head,size=unpack_from('<HHI',m);assert (typ,head,size)==(3,8,len(m))
    t,h,s=unpack_from('<HHI',m,8);assert t==1
    n,sty,flags,start,_=unpack_from('<IIIII',m,16);assert sty==flags==0
    names=[];offsets=[]
    for i in range(n):
        p=8+start+unpack_from('<I',m,8+h+4*i)[0]
        length=unpack_from('<H',m,p)[0];assert length<0x8000
        names.append(bytes(m[p+2:p+2+length*2]).decode('utf-16le'));offsets.append(p+2)
    p=8+s
    while p<len(m):
        t,h,z=unpack_from('<HHI',m,p);assert z>=h>0
        if t==0x102:
            assert names[unpack_from('<I',m,p+20)[0]]=='manifest'
            start,size,count=unpack_from('<HHH',m,p+24);assert size==20
            good=set()
            for i in range(count):
                q=p+16+start+i*size
                ns,k,raw,bsize,rsv,type_,value=unpack_from('<IIIHBBI',m,q)
                if names[k]=='versionCode':
                    assert names[ns]=='http://schemas.android.com/apk/res/android' and type_==0x10 and value==66
                    if code<=value:raise ValueError('versionCode must be higher than 66; also check prior releases before selecting it.')
                    pack_into('<I',m,q+16,code);good.add('code')
                elif names[k]=='versionName':
                    assert names[ns]=='http://schemas.android.com/apk/res/android' and type_==3 and names[value]=='0.66-release' and names.count('0.66-release')==1
                    if len(name)!=len(names[value]) or not re.fullmatch(r'0\.[0-9]{2}-release',name):raise ValueError('A version name of the same encoded length is required by this recovery builder.')
                    a=offsets[value];b=name.encode('utf-16le');m[a:a+len(b)]=b;good.add('name')
            assert good=={'code','name'}
            return bytes(m)
        p+=z
    raise ValueError('Root manifest tag not found.')

def inputs(dir,code,name):
    known=M['entries'];cur={p.relative_to(dir).as_posix():p for p in dir.rglob('*') if p.is_file()}
    if set(known)-set(cur):raise ValueError('Runtime directory is missing original package members.')
    for n in sorted(cur.keys()-known.keys()):
        if not n.startswith('assets/public/') or n.endswith(('.apk','.jks','.key','.pem','.p12')):raise ValueError('Unexpected extra package input: '+n)
    for n,p in cur.items():
        if p.is_symlink() or not p.resolve().is_relative_to(dir.resolve()):raise ValueError('Unexpected symlink: '+n)
    previous=cur['AndroidManifest.xml'].read_bytes()
    if sha(previous)!=known['AndroidManifest.xml']['base_sha256']:raise ValueError('Expected the exact baseline binary manifest. Android permission changes require separate review.')
    manifest=patch_version(previous,code,name)
    return cur,manifest

def main():
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('--runtime',required=True,type=Path);p.add_argument('--version-code',required=True,type=int);p.add_argument('--version-name',required=True);g=p.add_mutually_exclusive_group(required=True);g.add_argument('--verify-only',action='store_true');g.add_argument('--out',type=Path);a=p.parse_args()
    if not (66<a.version_code<=2100000000):p.error('Invalid versionCode for an in-place update.')
    paths,manifest=inputs(a.runtime,a.version_code,a.version_name)
    changed=[n for n,x in sorted(paths.items()) if n not in M['entries'] or sha(x.read_bytes())!=M['entries'][n]['base_sha256']]
    print(f'{len(paths)} package members. Changed from signed baseline:',', '.join(['AndroidManifest.xml']+changed))
    if a.verify_only:print('Verification only. No APK created.');return
    if a.out.exists():raise SystemExit('Output file already exists.')
    with ZipFile(a.out,'x') as z:
        for n in list(M['entries'])+sorted(paths.keys()-M['entries'].keys()):
            data=manifest if n=='AndroidManifest.xml' else paths[n].read_bytes()
            method=M['entries'].get(n,{}).get('zip_method',ZIP_DEFLATED)
            assert method in {ZIP_DEFLATED,ZIP_STORED}
            z.writestr(n,data,compress_type=method)
    with ZipFile(a.out) as z:
        if z.testzip() or len(z.namelist())!=len(paths) or z.read('AndroidManifest.xml')!=manifest:raise SystemExit('Output verification failed.')
    print('Unsigned package only. Align and sign separately using the original owner-held key.')

if __name__=='__main__':main()
