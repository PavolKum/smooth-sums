"""Use only division by 2, 3 and 5, with every factorization checked again in Lean."""
from pathlib import Path
import sys,math
root=Path(__file__).resolve().parent
src=root.parent/'evidence'/'late7.txt'
out=root.parent/'lean'/'DescendData.lean'
def data():
    ns=[int(t) for t in src.read_text().splitlines()]
    def valuation(n,p):
        i=0
        while n%p==0:i+=1;n//=p
        return i
    fam=[]
    cores=set()
    for n in ns:
        if n<=0:raise ValueError(n)
        i,j,k=(valuation(n,p) for p in (2,3,5))
        cores.add(n//(2**i*3**j*5**k))
        for u in range(i+1):
            for v in range(j+1):
                for w in range(k+1):
                    d=2**u*3**v*5**w
                    fam.append((n//d,u,v,w))
    fam.sort()
    if len(cores)!=len(ns) or len(set(v[0] for v in fam))!=len(fam):raise ValueError('duplicate classes')
    return ns,fam

def build():
    ns,fam=data()
    return '\n'.join(['namespace Descent',f'def seeds : List Nat := {ns}',
        'def rows : List (Nat × Nat × Nat × Nat) := [',
        ',\n'.join(f'  ({n}, {a}, {b}, {c})' for n,a,b,c in fam),']','end Descent',''])

if __name__=='__main__':
    result=build()
    if sys.argv[1:]==['--check']:
        if out.read_text(encoding='utf8')!=result:raise ValueError('different factors')
    else:out.write_text(result,encoding='utf8',newline='\n')
    x,y=data()
    print(len(x),'seeds',len(y),'including divisors,',len(y)-len(x),'additional targets,',min(t[0] for t in y),'smallest')
