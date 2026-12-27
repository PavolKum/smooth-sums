"""Generate and kernel-check batches sharing their smooth-closure and window proofs."""
from pathlib import Path
import os,sys,json,math,hashlib,time,tempfile,shutil,subprocess as sp
from bisect import bisect_right
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here.parent/'verify'))
from branch import order,allowed
sys.stdout.reconfigure(encoding='utf8')
inputs=here.parent/'evidence'/'late7.txt'

def targets():
    v=[int(x) for x in inputs.read_text().splitlines()]
    if len(v)!=63 or sorted(set(v))!=v or min(v)<8*10**9 or v[-1]!=11880262287:raise ValueError('inputs')
    return v

def effort(w,ns):
    # Model the checked search only to split at resource-friendly places.
    # Its prediction has no bearing on the Lean theorem.
    B=[0]*(len(w)+1);G=B.copy()
    for i in reversed(range(len(w))):
        B[i]=B[i+1]+w[i];G[i]=math.gcd(w[i],G[i+1])
    total=0
    def run(i,t):
        nonlocal total
        total+=1
        if t==0:raise ValueError('successful sum in list')
        if t>B[i] or t%G[i]:return
        run(i+1,t)
        if t>=w[i]:run(i+1,t-w[i])
    for n in ns:
        if n>=0:run(0,n)
    return total

def prepare(ns):
    lo,hi=min(ns),max(ns)
    pool=allowed(hi)
    rows=[]
    for i,a in enumerate(pool):
        terms=order(tuple(pool[i+1:bisect_right(pool,7*a//6)]))
        work=0 if a+sum(terms)<lo else effort(terms,[n-a for n in ns])
        rows.append((a,terms,work))
    return rows

def files(ns,parts,namespace):
    lo,hi=min(ns),max(ns);size=len(parts)
    header='set_option autoImplicit false\nset_option maxRecDepth 32000\nset_option Elab.async false\nset_option maxHeartbeats 6000000\n'
    head=header+'namespace Reject.Many.'+namespace
    foot='end Reject.Many.'+namespace
    yield 'Reject',(here/'Reject.lean').read_bytes()
    yield 'Many',(here/'Many.lean').read_bytes()
    text=['import Many',head,f'def targets : List Nat := {ns}',f'def pool{size} : List Nat := []',
          f'def hints{size} : List (List Nat) := []',
          f'theorem good{size} : batch 7 6 {lo} targets pool{size} hints{size} = true := by rfl']
    for j in reversed(range(size)):
        part=parts[j]
        text.extend([f'def a{j} : List Nat := {[a for a,t,w in part]}',
            f'def h{j} : List (List Nat) := {[t for a,t,w in part]}',
            f'def pool{j} := a{j} ++ pool{j+1}',f'def hints{j} := h{j} ++ hints{j+1}',
            f'theorem local{j} : piece 7 6 {lo} targets pool{j+1} a{j} h{j} = true := by decide +kernel',
            f'theorem good{j} : batch 7 6 {lo} targets pool{j} hints{j} = true :=',
            f'  Reject.Many.join local{j} (by decide +kernel) good{j+1}',foot])
        name=f'{namespace}P{j}'
        yield name,('\n'.join(text)+'\n').encode()
        text=[f'import {name}',head]
    text.extend(['theorem one : 1 ∈ pool0 := member pool0 [1] (by decide +kernel) 1 (by simp)',
        *[f'theorem close{p} : closed pool0 {hi} {p} = true := by decide +kernel' for p in (2,3,5)],
        'theorem ord : ordered pool0 = true := by decide +kernel',
        f'theorem failAll : ∀ n ∈ targets, ¬Fits 7 6 0 n := allMiss (hi:={hi}) one close2 close3 close5 ord good0 (by decide +kernel)',
        'theorem expanded : ∀ n ∈ ('+str(ns)+' : List Nat), ¬Fits 7 6 0 n := failAll',
        '#check @expanded','#print axioms expanded',foot])
    yield namespace,('\n'.join(text)+'\n').encode()

def partition(rows,budget=18000):
    parts=[];t=[];nodes=0
    max_rows=70 if budget>=27000 else 36
    for r in rows:
        if t and (nodes+r[2]>budget or len(t)>=max_rows):
            parts.append(t);t=[];nodes=0
        t.append(r);nodes+=r[2]
    if t:parts.append(t)
    return parts

def check(ns,namespace,parts):
    lean=shutil.which(os.environ.get('LEAN','lean'))
    if not lean or 'version 4.24.0,' not in sp.check_output([lean,'--version'],text=True):
        raise ValueError('Lean 4.24.0 required')
    build=Path(tempfile.mkdtemp(prefix='build-',dir=here.parent))
    start=time.monotonic()
    print('fresh',build.name,namespace,len(parts),'targets',json.dumps(ns),flush=True)
    for name,body in files(ns,parts,namespace):
        path=build/(name+'.lean')
        path.write_bytes(body)
        proc=sp.run([lean,'-j1','-o',name+'.olean',path.name],cwd=build,
            env=dict(os.environ,LEAN_PATH=str(build),LEAN_NUM_THREADS='1'),timeout=240*max(1,int(os.environ.get('SUMS_TIMEOUT_SCALE','1'))),
            capture_output=True,creationflags=sp.BELOW_NORMAL_PRIORITY_CLASS if os.name=='nt' else 0)
        out=(proc.stdout+proc.stderr).decode('utf8')
        (build/(name+'.txt')).write_text(out,encoding='utf8')
        print(name,hashlib.sha256(body).hexdigest(),proc.returncode,round(time.monotonic()-start,1),flush=True)
        if proc.returncode or 'sorry' in out:raise ValueError(out[:450])
        if name==namespace:
            ax=f"'Reject.Many.{namespace}.expanded' depends on axioms: [propext, Classical.choice, Quot.sound]"
            if ax not in out:raise ValueError(out[:400])
            print(ax)
            print('PASS',len(ns),'failures checked in Lean 4.24.0',flush=True)

if __name__=='__main__':
    start,end=map(int,sys.argv[1:3])
    if not 0<=start<end<=63:raise ValueError('index bounds')
    ns=targets()[start:end]
    rows=prepare(ns)
    parts=partition(rows,int(sys.argv[3]) if len(sys.argv)>3 else 18000)
    print(len(ns),'cases',sum(r[2] for r in rows),'search nodes',max(r[2] for r in rows),'largest row',
          len(parts),'units',flush=True)
    if len(sys.argv)>3:check(ns,f'Late{start}To{end}',parts)
