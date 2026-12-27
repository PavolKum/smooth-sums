"""Rebuild all 102 modules in dependency order. Set the number of workers explicitly."""
from pathlib import Path
import concurrent.futures as cf
import os, re, sys, shutil, tempfile, subprocess, time

root = Path(__file__).resolve().parent
def run(jobs):
    if not __debug__ or not 1 <= jobs <= 16: raise ValueError('Use 1 to 16 workers without -O')
    subprocess.run([sys.executable,'-I','-B','replay.py','--sources-only'],cwd=root,check=True)
    lean = shutil.which(os.environ.get('LEAN','lean'))
    if not lean or 'version 4.24.0,' not in subprocess.check_output([lean,'--version'],text=True):
        raise RuntimeError('Lean 4.24.0 required')
    build = Path(tempfile.mkdtemp(prefix='build-',dir=root))
    print('Fresh build', build.name, flush=True)
    start = time.monotonic()
    env = dict(os.environ,LEAN_PATH=str(build),LEAN_NUM_THREADS='1')
    modules = [line.split()[1][:-5] for line in (root/'sources.sha256').read_text().splitlines()]
    waiting = {}
    for name in modules:
        src = build/(name+'.lean')
        shutil.copyfile(root/'lean'/src.name,src)
        waiting[name] = set(re.findall(r'^import (\w+)',src.read_text(encoding='utf8'),re.M))
    def compile_one(name):
        p = subprocess.run([lean,'-j1','-o',name+'.olean',name+'.lean'],cwd=build,
                           env=env,capture_output=True,timeout=2400*max(1,int(os.environ.get('SUMS_TIMEOUT_SCALE','1'))))
        out = (p.stdout+p.stderr).decode('utf8')
        (build/(name+'.log')).write_text(out,encoding='utf8')
        if p.returncode or 'sorry' in out: raise ValueError(name+' '+out[-800:])
        if name=='Final54' and "'E54.final' depends on axioms: [propext, Classical.choice, Quot.sound]" not in out:
            raise ValueError(out[-800:])
        return name
    done = {'Std'}
    live = set()
    with cf.ThreadPoolExecutor(jobs) as pool:
        while waiting or live:
            for name in list(waiting):
                if len(live)>=jobs: break
                if waiting[name]<=done:
                    live.add(pool.submit(compile_one,name))
                    del waiting[name]
            if not live: raise RuntimeError('Unresolved imports')
            ready,live=cf.wait(live,return_when=cf.FIRST_COMPLETED)
            for future in ready:
                name=future.result()
                done.add(name)
                print(len(done)-1,name,round(time.monotonic()-start,1),flush=True)
    if len(done)!=103 or 'Final54' not in done: raise RuntimeError('Incomplete')
    subprocess.run([sys.executable,'-I','-B','check_E.py','lean/Lower54.lean','exceptions_54.txt'],check=True,cwd=root)
    print('PASS 102 modules, E54.final and decimal list', flush=True)

if __name__=='__main__':
    run(int(sys.argv[1]) if len(sys.argv)==2 else 1)
