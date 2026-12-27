"""Independent Lean replays. Only the standard Python library and Lean 4.24.0 are needed."""
import argparse, concurrent.futures, os, re, subprocess, sys
from pathlib import Path
here = Path(__file__).resolve().parent
def check(*args):
    p = subprocess.run([sys.executable,'-I','-B',*map(str,args)], cwd=here,
                       capture_output=True,env=dict(os.environ,LEAN_NUM_THREADS='1'))
    log = (p.stdout + p.stderr).decode('utf8',errors='replace')
    if p.returncode:
        print(log[-2000:],flush=True)
        raise RuntimeError('failed '+str(args[:3]))
    print('PASS',*args[:5],log.strip().splitlines()[-1][:130],flush=True)
    return log

def group(i):
    start = i * 3
    log = check('negative/late.py',start,start+3,21000 if i else 27000)
    names = re.findall(r'^fresh (build-\S+) ',log,re.M)
    if len(names)!=1 or 'PASS 3 failures checked' not in log:raise ValueError('incomplete batch')
    return names[0]

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('stage',choices=['quick','points','tails','critical','joined','interval','descent','all'])
    parser.add_argument('--jobs',type=int,choices=range(1,13),default=1)
    args=parser.parse_args()
    if not __debug__: raise RuntimeError('Use Python without -O')
    def want(label):return args.stage in ('all',label)
    def test(*args):check('negative/test.py',3600*max(1,int(os.environ.get('SUMS_TIMEOUT_SCALE','1'))),*args)
    if want('quick'):
        test('Toy','Strict69','TrueSum','Probe','TightRej','First7Sum','Many')
        check('negative/descend.py','--check')
    if want('points'):
        test('Closed','Strict','Neighbors','Forecast')
        test('NextProbe','NextNeighbors')
        test('Closed32','Open32','JumpNeighbors')
    if want('tails'):
        for name in ('--strict','--forecast','--seven','--split'):check('lean_check.py',name)
        test('Wheel')
    if want('critical'):test('Critical')
    if want('joined'):test('Joined')
    if want('interval'):test('Plateau')
    if want('descent'):
        check('negative/descend.py','--check')
        test('Descent')
        with concurrent.futures.ThreadPoolExecutor(args.jobs) as pool:
            builds=list(pool.map(group,range(21)))
        check('negative/join_late.py',*builds)
    print('Completed',args.stage,flush=True)
if __name__=='__main__':main()
