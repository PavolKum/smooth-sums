"""Materialize the release's flat module layout from the browsable Git tree."""
from pathlib import Path
import tempfile, hashlib, subprocess, sys
root=Path(__file__).resolve().parent

def main():
    args=sys.argv[1:]
    if not __debug__ or sys.version_info<(3,10) or (args and args not in [['--files']]+[[str(n)] for n in range(1,9)]):
        raise SystemExit('Python 3.10+ without -O. Choose --files or a worker count from 1 to 8.')
    shared=root.parent/'seven-six'
    files=[p for folder in (root,shared) for p in (*folder.glob('*.lean'),*(folder/'generated').rglob('*.lean'))]
    paths={p.name:p for p in files}
    if len(files)!=5358 or len(paths)!=5358:raise ValueError('incomplete or duplicate module')
    for f in ('README.md','source_replay.py','lean-toolchain'):paths[f]=root/f
    manifest=(root/'SHA256SUMS').read_text(encoding='ascii').splitlines()
    if len(manifest)!=len(paths):raise ValueError('manifest length')
    order=[]
    for line in manifest:
        digest,name=line.split('  ',1)
        p=paths.pop(name)
        if p.is_symlink() or not p.resolve().is_relative_to(root.parent) or hashlib.sha256(p.read_bytes()).hexdigest()!=digest:
            raise ValueError(name)
        order.append(p)
    if paths:raise ValueError('missing files')
    print('PASS 5358 Lean source files and three supporting files',flush=True)
    stage=Path(tempfile.mkdtemp(prefix='build-flat-',dir=root))
    print('Flat replay directory',stage,flush=True)
    for p in order+[root/'SHA256SUMS']:
        (stage/p.name).write_bytes(p.read_bytes())
    subprocess.run([sys.executable,'-I','-B','source_replay.py',*args],cwd=stage,check=True)
if __name__=='__main__':main()
