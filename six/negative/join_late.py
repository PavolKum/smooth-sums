"""Use freshly built modules from the 21 negative runs in a single final Lean proof."""
from pathlib import Path
import os,sys,json,shutil,tempfile,hashlib,time,subprocess as sp
sys.path.insert(0,str(Path(__file__).resolve().parent))
from late import targets,prepare,partition,files
here=Path(__file__).resolve().parents[1]
sys.stdout.reconfigure(encoding='utf8')
lean=shutil.which(os.environ.get('LEAN','lean'))
if not lean or 'version 4.24.0,' not in sp.check_output([lean,'--version'],text=True):
    raise ValueError('Lean 4.24.0 required')
build=Path(tempfile.mkdtemp(prefix='build-',dir=here))
paths=[build]
sources=targets()
print('fresh',build.name,flush=True)
if len(sys.argv)!=22:sys.exit('Supply all 21 build directories in target order.')
for j,start in enumerate(range(0,63,3)):
    stop=start+3;name=f'Late{start}To{stop}'
    prev=Path(sys.argv[j+1]).resolve()
    if prev.parent!=here or not prev.name.startswith('build-'):raise ValueError(prev)
    ns=sources[start:stop]
    parts=partition(prepare(ns),21000 if start else 27000)
    for mod,body in files(ns,parts,name):
        if (prev/(mod+'.lean')).read_bytes()!=body or not (prev/(mod+'.olean')).is_file():
            raise ValueError('incomplete or different build '+name+'/'+mod)
    paths.append(prev)
    print(name,len(parts),'source groups reconciled',flush=True)

for name in ['Oct','Half','Split','DescendData','Descend','LateJoin']:
    src=build/(name+'.lean')
    src.write_bytes((here/'lean'/src.name).read_bytes())
    code=sp.run([lean,'-j1','-o',name+'.olean',src.name],cwd=build,
                env=dict(os.environ,LEAN_PATH=os.pathsep.join(map(str,paths)),LEAN_NUM_THREADS='1'),timeout=240*max(1,int(os.environ.get('SUMS_TIMEOUT_SCALE','1'))),
                capture_output=True,encoding='utf8')
    output=code.stdout+code.stderr
    print(src.name,hashlib.sha256(src.read_bytes()).hexdigest(),code.returncode,flush=True)
    (build/(name+'.txt')).write_text(output,encoding='utf8')
    if code.returncode or 'sorry' in output:raise ValueError(output[:600])
    if name=='LateJoin':
        for theorem in ('all63','all149'):
            if f"'Descent.{theorem}' depends on axioms: [propext, Classical.choice, Quot.sound]" not in output:
                raise ValueError(output[:500])
        print(output.strip())
print('PASS all 63 seeds and all 149 distinct failures')
