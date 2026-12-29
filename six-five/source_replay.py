"""Rebuild the pinned Smooth Sums 6/5 proof in a new directory."""
from pathlib import Path
import tempfile, hashlib, subprocess, sys, os, re, shutil, time
from concurrent.futures import ThreadPoolExecutor,wait,FIRST_COMPLETED
root=Path(__file__).resolve().parent
sys.stdout.reconfigure(encoding='utf8')
sys.stderr.reconfigure(encoding='utf8')
source_id='271ab52c887ee17018a1a4dd782ef8497ddc8996f13515431ab6f82aae0b8eff'
claims={'Final65':('strictGapProved','closedGapProved','cutoffs'),
        'Reader65':('inclusiveCutoff','strictCutoff')}
def check_sources():
    checked={'Std','Lean'}
    modules={}
    payload={}
    identity=hashlib.sha256()
    metadata={'README.md','source_replay.py','lean-toolchain'}
    for line in (root/'SHA256SUMS').read_text('ascii').splitlines():
        h,f=line.split('  ',1)
        if f in metadata:
            metadata.remove(f)
            if hashlib.sha256((root/f).read_bytes()).hexdigest()!=h:raise RuntimeError('metadata changed')
            continue
        if not re.fullmatch(r'[A-Za-z0-9_]+\.lean',f) or f[:-5] in checked:raise ValueError(f)
        if (root/f).is_symlink():raise ValueError(f)
        blob=(root/f).read_bytes()
        if hashlib.sha256(blob).hexdigest()!=h:raise ValueError('digest: '+f)
        txt=blob.decode('utf8')
        payload[f]=blob
        identity.update((line+'\n').encode('ascii'))
        if f!='DigitsTree.lean' and any(x in txt for x in ('"', '«', '»')):
            raise ValueError('unexpected literal in '+f)
        imports=set()
        for stmt in txt.splitlines():
            if not stmt.strip().startswith('import '):continue
            if not re.fullmatch(r'import [A-Za-z0-9_]+',stmt):raise ValueError('import: '+f)
            mod=stmt.split()[1]
            if mod=='Lean' and f!='DigitsTree.lean':raise ValueError('Lean import: '+f)
            imports.add(mod)
        if not imports<=checked:raise ValueError(('import order',f,imports-checked))
        code=re.sub(r'/-.*?-/|--[^\n]*','',txt,flags=re.S)
        if re.search(r'#eval|\b(sorry|sorryAx|axiom|admit|native_decide|unsafe|implemented_by|extern|elab|macro|macro_rules|by_elab|run_tac|run_cmd|run_meta|run_elab|initialize|builtin_initialize|opaque|partial|notation|instance)\b',code):
            raise ValueError('inspect proof source '+f)
        if f!='DigitsTree.lean' and re.search(r'\b(elab_rules|syntax)\b',code):raise ValueError(f)
        for key in re.findall(r'\bset_option\s+(\S+)',code):
            if key not in ('autoImplicit','maxRecDepth','maxHeartbeats','Elab.async'):
                raise ValueError('unexpected option '+key+' in '+f)
        modules[f[:-5]]=imports
        checked.add(f[:-5])
    if metadata or len(modules)!=5358 or identity.hexdigest()!=source_id:
        raise ValueError('unexpected release source set or order')
    if not {'Oct','Half','SevenEnd','Ribbon','Tiles','DigitsTree'}<=checked:raise ValueError('incomplete')
    if not {'Final65','Gaps65','Reduce65','Cover65_0','Cover65_1','ReplayResult'}<=checked:raise ValueError('missing final components')
    if 'Final65' in modules:
        if list(modules)[-1]!='Reader65' or not {'Group0','Group1','Group2','InitialDone',
            'CrossAll','MiddleDone','JointSeven','LastDone','SharpDone'}<=checked:
            raise ValueError('incomplete combined proof')
        for pattern,count in [(r'Tile65_0_\d+_\d+_\d+',16),(r'Tile65_1_\d+_\d+_\d+',160),(r'Mid\d+_\d+_\d+',468),(r'Band\d+_\d+_\d+_\d+',118)]:
            if sum(bool(re.fullmatch(pattern,m)) for m in modules)!=count:
                raise ValueError('wrong number of interval imports')
        closure=set()
        def visit(name):
            if name in closure or name in ('Lean','Std'):return
            closure.add(name)
            for m in modules[name]:visit(m)
        visit('Reader65')
        if closure!=set(modules):raise ValueError('unreachable modules')
    return modules,payload
def main():
    if not __debug__ or sys.version_info<(3,10):raise SystemExit('Python 3.10+ without -O')
    modules,payload=check_sources()
    target=list(modules)[-1]
    print('PASS source inventory',len(modules),'modules. Last module',target,flush=True)
    if sys.argv[1:]==['--files']:return
    jobs=int(sys.argv[1]) if len(sys.argv)==2 else 1
    if not 1<=jobs<=8:raise ValueError('Select 1 to 8 workers')
    tool=shutil.which(os.environ.get('LEAN','lean'))
    if tool is None:raise SystemExit('Need full Lean 4.24.0 installation')
    build=Path(tempfile.mkdtemp(prefix='build-',dir=root))
    print('Fresh build',build.name,flush=True)
    version=subprocess.check_output([tool,'--version'],cwd=build,text=True)
    print(version.strip(),flush=True)
    if 'version 4.24.0,' not in version:raise RuntimeError(version)
    env=dict(os.environ,LEAN_PATH=str(build),LEAN_NUM_THREADS='1')
    start=time.monotonic()
    def one(name):
        if (root/'STOP').exists():raise RuntimeError('STOP')
        src=name+'.lean'
        (build/src).write_bytes(payload[src])
        # With parallel command elaboration a single slab could retain many
        # large intermediate integers at once, even with one worker thread.
        p=subprocess.run([tool,'-j1','-DElab.async=false','-o',name+'.olean',src],cwd=build,env=env,capture_output=True,
                         stdin=subprocess.DEVNULL,timeout=1800,creationflags=(subprocess.BELOW_NORMAL_PRIORITY_CLASS|subprocess.CREATE_NO_WINDOW) if os.name=='nt' else 0)
        log=(p.stdout+p.stderr).decode('utf8')
        (build/(name+'.out')).write_text(log,encoding='utf8')
        if p.returncode==-9 and sys.platform=='linux' and not log:
            return (name,False)
        if p.returncode or 'sorry' in log or 'error:' in log or not (build/(name+'.olean')).exists():
            raise ValueError((name,p.returncode,log[:500]))
        for found in re.findall(r'depends on axioms: \[([^\]]*)\]',log):
            if not set(found.split(', '))<={'propext','Quot.sound','Classical.choice'}:raise ValueError(found)
        if name in claims:
            if 'depends on axioms:' not in log:raise ValueError('missing final report')
            for decl in claims[name]:
                check=f"'SixFifths.{decl}' depends on axioms: [propext, Classical.choice, Quot.sound]"
                if check not in log.splitlines():raise ValueError(check)
            print(log,flush=True)
        return (name,True)
    done={'Std','Lean'}
    retry=[]
    alone=('T0_','T1_','T2_','Stock','CrossAll','MiddleDone','InitialDone','LastDone','SharpDone','ReplayResult','Reduce65','Gaps65','Final65','Cover65_')
    active=set()
    with ThreadPoolExecutor(max_workers=jobs) as pool:
        while modules or active or retry:
            if retry and not active:
                # Retry a killed compiler once, alone. Only a fresh success
                # counts. Never retry a rejected proof or a timeout.
                name=retry.pop()
                print('Isolated retry after SIGKILL',name,flush=True)
                name,success=one(name)
                if not success:raise RuntimeError('SIGKILL on isolated module '+name)
                done.add(name)
                print(len(done)-2,name,round(time.monotonic()-start,1),flush=True)
                continue
            for name in list(modules):
                if retry or len(active)>=jobs:break
                if modules[name]<=done:
                    if active and name.startswith(alone):continue
                    active.add(pool.submit(one,name));del modules[name]
                    if name.startswith(alone):break
            if not active:raise RuntimeError('import cycle')
            ready,active=wait(active,return_when=FIRST_COMPLETED)
            for future in ready:
                name,success=future.result()
                if not success:
                    retry.append(name)
                    jobs=max(1,jobs//2)
                    print('Compiler killed',name,'reducing concurrency to',jobs,flush=True)
                    continue
                done.add(name)
                print(len(done)-2,name,round(time.monotonic()-start,1),flush=True)
    if target not in done:raise RuntimeError('missing root')
    print('PASS',target,len(done)-2,'modules')
if __name__=='__main__':main()
