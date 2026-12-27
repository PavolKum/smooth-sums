"""Rebuild one negative certificate with one Lean thread and an explicit time limit."""
from pathlib import Path
import os,sys,subprocess as sp,shutil,tempfile,hashlib,time
import datetime
root=Path(__file__).resolve().parent
sys.stdout.reconfigure(encoding='utf-8')
limit=int(sys.argv[1])
lean=shutil.which(os.environ.get('LEAN','lean'))
if not lean or 'version 4.24.0,' not in sp.check_output([lean,'--version'],text=True):raise RuntimeError('Lean 4.24.0 required')
build=Path(tempfile.mkdtemp(prefix='build-',dir=root.parent))
large={'Closed','Strict','Forecast','NextProbe','Seven','Open32','Closed32','RightRej','Break7'}
positive={
    'First7Sum':('atLimit',),
    'Neighbors':('closedLeft','closedRight','strictLeft','strictRight','probeLeft','probeRight','rescuedByEquality'),
    'NextNeighbors':('nextLeft','nextRight'),
    'SevenNeighbors':('sevenLeft','sevenRight'),
    'JumpNeighbors':('open32Left','open32Right','closed32Left','closed32Right','rescuedAt32')}
def units(name):
    """Split at declaration boundaries. Keep the same Lean declarations, in order."""
    src=root/(name+'.lean'+('.fail' if name=='TrueSum' else ''))
    if name not in large:
        return [(name,src.read_bytes())]
    lines=src.read_text(encoding='utf8').splitlines(keepends=True)
    starts=[i for i,line in enumerate(lines) if line.startswith('def a') and ' : List Nat' in line]
    stop=next(i for i,line in enumerate(lines) if line.startswith('theorem hasOne '))
    width=int(os.environ.get('REJECT_GROUP','5'))
    header=next(i+1 for i,line in enumerate(lines) if line.strip()=='namespace Reject.'+name)
    if not (width>0 and lines[0].strip()=='import Reject' and starts[0]>header and lines[-1].strip()=='end Reject.'+name):
        raise ValueError('bad source layout')
    spans=[header]+starts[width::width]+[stop,len(lines)-1]
    result=[];prev='Reject'
    for i,(l,r) in enumerate(zip(spans,spans[1:])):
        title=name if i==len(spans)-2 else f'{name}Piece{i}'
        body=f'import {prev}\n'+''.join(lines[1:header]+lines[l:r]+lines[-1:])
        result.append((title,body.encode()))
        prev=title
    return result
combined=sys.argv[2:]==['Joined']
sharp=sys.argv[2:]==['Plateau']
critical=sys.argv[2:]==['Critical']
descent=sys.argv[2:]==['Descent']
wheel=sys.argv[2:]==['Wheel']
files=['Reject']+(['Seven','SevenNeighbors'] if combined else ['TightRej','RightRej'] if sharp else sys.argv[2:])
if critical:files=['Reject','Break7','First7Sum']
if descent or wheel:files=['Reject']
start=time.monotonic()
work=[]
for name in files:
    if name not in large|set(positive)|{'Reject','Toy','Strict69','TrueSum','Probe','TightRej','Many'}:raise ValueError(name)
    work+=units(name)
more='Oct Build Supply Four OddCases OddAll Reach Half SevenLists SevenEnd Join CloseSeven'.split() if combined else []
if sharp:more='Oct Build Supply Four OddCases OddAll Reach Half SevenLists SevenEnd Join Tight Gap SharpEnd SharpRange'.split()
if critical:more=['First7']
if descent:more=['Oct','Half','Split','DescendData','Descend']
if wheel:more='Oct Build Supply Four OddCases OddAll Reach Half SevenLists SevenEnd Join Split DescendData Descend FirstFailure'.split()
print('fresh build',build.name,flush=True)
for name in more:
    if name=='Gap':
        sys.path.insert(0,str(root.parent))
        from gap_units import pieces
        work+=pieces(root.parent/'lean/Gap.lean')
    else:work.append((name,(root.parent/'lean'/(name+'.lean')).read_bytes()))
for name,source in work:
    src=build/(name+'.lean')
    src.write_bytes(source)
    cmd=[lean,'-j1','-o',name+'.olean',src.name]
    r=sp.run(cmd,cwd=build,env=dict(os.environ,LEAN_PATH=str(build)),stdout=sp.PIPE,stderr=sp.STDOUT,
        creationflags=sp.BELOW_NORMAL_PRIORITY_CLASS if os.name=='nt' else 0,
        timeout=max(.01,limit-(time.monotonic()-start)))
    output=r.stdout.decode('utf8')
    (build/(name+'.txt')).write_text(output,encoding='utf8')
    print(src.name,hashlib.sha256(src.read_bytes()).hexdigest(),r.returncode,round(time.monotonic()-start,2),flush=True)
    if name=='TrueSum':
        if r.returncode==0 or 'is false' not in output or 'partOK 5 4 0 69' not in output:raise ValueError(output[:300])
    else:
        if r.returncode or 'sorry' in output:raise RuntimeError(output[:500])
        if name in more or name.startswith('Gap'):
            if name=='FirstFailure':
                if "'Join.reduction' depends on axioms: [propext, Classical.choice, Quot.sound]" not in output:
                    raise ValueError(output[:500])
                print(output.strip())
            if name=='Descend':
                if not all(token in output for token in (
                        "'Descent.reduced' depends on axioms: [propext, Quot.sound]",
                        "'Descent.distinct' depends on axioms: [propext, Quot.sound]",
                        "'Descent.size' does not depend on any axioms")):
                    raise ValueError(output[:500])
                print(output.strip())
            if name=='First7':
                for label in ('closedRule','openRule'):
                    if f"'First7.{label}' depends on axioms: [propext, Classical.choice, Quot.sound]" not in output:
                        raise ValueError(output[:500])
                print(output.strip())
            if name in ('SharpEnd','SharpRange'):
                for label in (('equalSets','forced','minimal') if name=='SharpEnd' else ('exactInterval','noLarger')):
                    if f"'Plateau.{label}' depends on axioms: [propext, Classical.choice, Quot.sound]" not in output:
                        raise ValueError(output[:500])
                print(output.strip())
            if name=='CloseSeven':
                for label in ('last7','exactly7','bothConventions'):
                    if f"'Join.{label}' depends on axioms: [propext, Classical.choice, Quot.sound]" not in output:
                        raise ValueError(output[:500])
                print(output.strip())
        elif name=='Many':
            if "'Reject.Many.allMiss' depends on axioms: [propext, Classical.choice, Quot.sound]" not in output:
                raise ValueError(output[:500])
            print(output.strip())
        elif name in positive:
            for label in positive[name]:
                token=f"'Reject.{name}.{label}'"
                if not any(token+suffix in output for suffix in (' does not depend on any axioms',' depends on axioms: [propext, Classical.choice, Quot.sound]',' depends on axioms: [propext, Quot.sound]',' depends on axioms: [propext]')):
                    raise ValueError('check witness output: '+output[:300])
            print(output.strip())
        elif name not in {'Probe','Reject'} and 'Piece' not in name:
            if f"'Reject.{name}.lastFails' depends on axioms: [propext, Classical.choice, Quot.sound]" not in output:raise ValueError(output[:300])
            print(output.strip())
print('VERIFIED REQUESTED CASES','Reject '+' '.join(sys.argv[2:]),flush=True)
