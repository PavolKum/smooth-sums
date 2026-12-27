"""Rebuild the implication from ten finite interval claims. No claim to verify those premises."""
import os,re,tempfile,subprocess,shutil,hashlib,sys
from pathlib import Path
here=Path(__file__).resolve().parent
sys.stdout.reconfigure(encoding='utf-8')
lean=shutil.which(os.environ.get("LEAN","lean"))
if not lean or 'version 4.24.0,' not in subprocess.check_output([lean,'--version'],text=True):
    raise RuntimeError('Select Lean 4.24.0 via PATH or LEAN')
build=Path(tempfile.mkdtemp(prefix='build-',dir=here))
env=dict(os.environ,LEAN_PATH=str(build),LEAN_NUM_THREADS='1')
order='Oct Build Supply Cases65 Six65 Half Lists65 Final65'.split()
if '--windows' in sys.argv:order=['Oct','Build','Supply','Windows']
if '--four' in sys.argv:order=['Oct','Build','Supply','Four']
if '--split' in sys.argv:order=['Oct','Half','Split']
if '--odd' in sys.argv or '--reach' in sys.argv or '--seven' in sys.argv:
    order=['Oct','Build','Supply','Four','OddCases','OddAll']
if '--reach' in sys.argv or '--seven' in sys.argv:order.append('Reach')
if '--seven' in sys.argv:order.extend(['Half','SevenLists','SevenEnd'])
if '--tight' in sys.argv:
    order='Oct Build Supply Four OddCases OddAll Reach Half SevenLists SevenEnd Tight'.split()
if '--forecast' in sys.argv:order=['Oct','Build','Supply','Half','Windows','WindowCases','WindowEnd']
if '--strict' in sys.argv:order+='StrictSupply StrictCases StrictLists StrictSix StrictFinal'.split()
for name in order:
    file=name+'.lean'
    raw=(here/'lean'/file).read_bytes()
    if re.search(rb'\b(sorry|axiom|admit|native_decide|unsafe|implemented_by|extern|elab|macro|run_tac|run_cmd|opaque|partial)\b',raw):
        raise ValueError('review source before use: '+name)
    (build/file).write_bytes(raw)
    p=subprocess.run([lean,'-j1','-o',name+'.olean',file],cwd=build,env=env,capture_output=True,timeout=240*max(1,int(os.environ.get('SUMS_TIMEOUT_SCALE','1'))))
    s=(p.stdout+p.stderr).decode('utf8')
    if p.returncode or 'sorry' in s:
        (build/(name+'.err')).write_text(s,encoding='utf8')
        print(s[:1500])
        raise RuntimeError(name+': see '+str(build.name))
    print(name,hashlib.sha256(raw).hexdigest(),flush=True)
    if name=='Tight':
        if "'Oct.Tight.tail' depends on axioms: [propext, Classical.choice, Quot.sound]" not in s:raise RuntimeError(s)
        print(s)
    if name=='Split':
        expected=[line.split()[-1] for line in raw.decode().splitlines() if line.startswith('#print axioms')]
        if len(set(expected))!=27 or not {'split','fromRes','split_iff','windowCheck','certOK_sound','Test.certFail'}<=set(expected):
            raise RuntimeError('missing declaration checks')
        for label in expected:
            prefix=f"'Oct.{label}' "
            allowed={'propext','Quot.sound','Classical.choice'}
            if not any(t==prefix+'does not depend on any axioms' or
                  (t.startswith(prefix+'depends on axioms: [') and set(t.split('[')[-1].rstrip(']').split(', '))<=allowed)
                  for t in s.splitlines()):
                print(s[:600]);raise RuntimeError('inspect '+label)
        print(s)
    if name in ('Final65','StrictFinal'):
        if f"'Oct.{name}.tail65half' depends on axioms: [propext, Classical.choice, Quot.sound]" not in s:raise RuntimeError(s)
        print(s)
    if name in ('Windows','WindowEnd'):
        theorem='forever' if name=='Windows' else 'tail'
        if f"'Oct.Windows.{theorem}' depends on axioms: [propext, Classical.choice, Quot.sound]" not in s:raise RuntimeError(s)
        print(s)
    extra={'Four':('twoLevels','widthIncreases'),'OddCases':('small',),'OddAll':('supply',),
           'Reach':('sharp',),'SevenEnd':('tail',)}
    if name in extra:
        for theorem in extra[name]:
            if not any(t.startswith(f"'Oct.Four.{theorem}' depends on axioms: [") and
                       t.split('[')[-1].rstrip(']') in ('propext, Classical.choice, Quot.sound','propext, Quot.sound','propext')
                       for t in s.splitlines()):raise RuntimeError(s)
        print(s)
