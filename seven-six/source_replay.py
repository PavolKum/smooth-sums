"""Recheck a private proof export in a new directory, without search programs or a network."""
from pathlib import Path
import tempfile, hashlib, subprocess, sys, os, re, shutil, time
from concurrent.futures import ThreadPoolExecutor,wait,FIRST_COMPLETED
root=Path(__file__).resolve().parent
sys.stdout.reconfigure(encoding='utf8')
sys.stderr.reconfigure(encoding='utf8')
final_names=('cutoff','strictCutoff','sameTotals','cutoffAtLower')
def check_sources():
    checked={'Std','Lean'}
    modules={}
    for line in (root/'SHA256SUMS').read_text('ascii').splitlines():
        h,f=line.split('  ',1)
        if f in ('README.md','source_replay.py','lean-toolchain'):
            if hashlib.sha256((root/f).read_bytes()).hexdigest()!=h:raise RuntimeError('metadata changed')
            continue
        if not re.fullmatch(r'[A-Za-z0-9_]+\.lean',f) or f[:-5] in checked:raise ValueError(f)
        blob=(root/f).read_bytes()
        if hashlib.sha256(blob).hexdigest()!=h:raise ValueError('digest: '+f)
        txt=blob.decode('utf8')
        imports=set(re.findall(r'^import (\w+)',txt,re.M))
        if not imports<=checked:raise ValueError(('import order',f,imports-checked))
        code=re.sub(r'/-.*?-/|--[^\n]*','',txt,flags=re.S)
        if re.search(r'\b(sorry|axiom|admit|native_decide|unsafe|implemented_by|extern|elab|macro|run_tac|run_cmd|opaque|partial)\b',code):
            raise ValueError('inspect proof source '+f)
        if 'elab_rules' in code and f!='DigitsTree.lean':raise ValueError(f)
        modules[f[:-5]]=imports
        checked.add(f[:-5])
    if not {'Oct','Half','SevenEnd','Ribbon','Tiles','DigitsTree'}<=checked:raise ValueError('incomplete')
    if 'ReplayResult' in modules:
        if list(modules)[-1]!='ReplayResult' or not {'Group0','Group1','Group2','InitialDone',
            'CrossAll','MiddleDone','JointSeven','LastDone','SharpDone'}<=checked:
            raise ValueError('incomplete combined proof')
        for pattern,count in [(r'Mid\d+_\d+_\d+',468),(r'Band\d+_\d+_\d+_\d+',118)]:
            if sum(bool(re.fullmatch(pattern,m)) for m in modules)!=count:
                raise ValueError('wrong number of interval imports')
        closure=set()
        def visit(name):
            if name in closure or name in ('Lean','Std'):return
            closure.add(name)
            for m in modules[name]:visit(m)
        visit('ReplayResult')
        if closure!=set(modules):raise ValueError('unreachable modules')
    return modules
def main():
    if not __debug__ or sys.version_info<(3,10):raise SystemExit('Python 3.10+ without -O')
    modules=check_sources()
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
    if 'version 4.24.0,' not in version:raise RuntimeError(version)
    env=dict(os.environ,LEAN_PATH=str(build),LEAN_NUM_THREADS='1')
    start=time.monotonic()
    def one(name):
        if (root/'STOP').exists():raise RuntimeError('STOP')
        src=name+'.lean'
        shutil.copyfile(root/src,build/src)
        # With parallel command elaboration a single slab could retain many
        # large intermediate integers at once, even with one worker thread.
        p=subprocess.run([tool,'-j1','-DElab.async=false','-o',name+'.olean',src],cwd=build,env=env,capture_output=True,
                         timeout=1800,creationflags=subprocess.BELOW_NORMAL_PRIORITY_CLASS if os.name=='nt' else 0)
        log=(p.stdout+p.stderr).decode('utf8')
        (build/(name+'.out')).write_text(log,encoding='utf8')
        if p.returncode==-9 and sys.platform=='linux' and not log:
            return (name,False)
        if p.returncode or 'sorry' in log or 'error:' in log or not (build/(name+'.olean')).exists():
            raise ValueError((name,p.returncode,log[:500]))
        for found in re.findall(r'depends on axioms: \[([^\]]*)\]',log):
            if not set(found.split(', '))<={'propext','Quot.sound','Classical.choice'}:raise ValueError(found)
        if name==target:
            if 'depends on axioms:' not in log:raise ValueError('missing final report')
            if target=='ReplayResult':
                for decl in final_names:
                    check=f"'SmoothSums.{decl}' depends on axioms: [propext, Classical.choice, Quot.sound]"
                    if check not in log:raise ValueError(check)
            print(log,flush=True)
        return (name,True)
    done={'Std','Lean'}
    retry=[]
    alone=('T0_','T1_','T2_','Stock','CrossAll','MiddleDone','InitialDone','LastDone','SharpDone','ReplayResult')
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
