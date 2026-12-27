"""Rebuild from the exact 102 Lean sources in an empty directory, no third-party Python packages."""
import hashlib, os, re, shutil, subprocess, sys, tempfile, time
from pathlib import Path

root=Path(__file__).resolve().parent
invocation=Path.cwd()
os.chdir(root)
sys.stdout.reconfigure(encoding='utf-8')
manifest=[s.split() for s in Path('sources.sha256').read_text().splitlines()]
names=[name for _,name in manifest]
if len(set(names))!=102 or len(names)!=102 or names[-1]!='Final54.lean':
    raise ValueError('incomplete manifest')
seen={'Std'}
for digest,name in manifest:
    if not re.fullmatch(r'\w+\.lean',name): raise ValueError(name)
    data=(root/'lean'/name).read_bytes()
    if hashlib.sha256(data).hexdigest()!=digest: raise ValueError('source changed: '+name)
    src=data.decode('utf8')
    for mod in re.findall(r'^import (\w+)',src,re.M):
        if mod not in seen: raise ValueError('missing import '+mod)
    seen.add(Path(name).stem)
print('102 source hashes and import order verified',flush=True)
if sys.argv[1:]==['--sources-only']:sys.exit(0)
lean=shutil.which(os.environ.get('LEAN','lean'))
if not lean or 'version 4.24.0,' not in subprocess.check_output([lean,'--version'],text=True):
    raise RuntimeError('Select Lean 4.24.0 via PATH or LEAN')
finishing=len(sys.argv)==3 and sys.argv[1]=='--recheck-final'
if finishing:
    build=(invocation/sys.argv[2]).resolve(strict=True)
    if build.parent!=root or not build.name.startswith('build-'):
        raise ValueError('expected a local build directory')
    for digest,name in manifest:
        if hashlib.sha256((build/name).read_bytes()).hexdigest()!=digest:
            raise ValueError('built source differs: '+name)
        if not (build/(Path(name).stem+'.olean')).is_file():
            raise ValueError('incomplete build: '+name)
    print('Rechecking final statement and list with cached imports. This is not a clean build.')
else:
    build=Path(tempfile.mkdtemp(prefix='build-',dir=root))
env=dict(os.environ,LEAN_PATH=str(build),LEAN_NUM_THREADS='1')
start=time.monotonic()
for i,name in enumerate(names,1):
    if finishing and name!='Final54.lean':continue
    if not finishing:shutil.copyfile(root/'lean'/name,build/name)
    target=[] if finishing else ['-o',Path(name).stem+'.olean']
    result=subprocess.run([lean,'-j','1',*target,name],
                          cwd=build,env=env,stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
    output=result.stdout.decode('utf8')
    if not finishing:(build/(name+'.log')).write_text(output,encoding='utf8')
    if result.returncode or 'sorry' in output:
        raise RuntimeError(name+': '+output[-1000:])
    print(i,name,round(time.monotonic()-start,1),flush=True)
if "'E54.final' depends on axioms: [propext, Classical.choice, Quot.sound]" not in output:
    raise RuntimeError(output)
print(output,flush=True)
subprocess.run([sys.executable,'-I','-B','check_E.py','lean/Lower54.lean','exceptions_54.txt'],check=True)
