"""Fast checks on a clean Smooth Sums release. The Lean builds are separate."""
from pathlib import Path
import copy, hashlib, json, re, subprocess, sys
root=Path(__file__).resolve().parent

def require(test,reason):
    if not test: raise ValueError(reason)
def read(name):return (root/name).read_text(encoding='utf8')
def check_manifest():
    found=set()
    for line in read('SHA256SUMS').splitlines():
        digest,name=line.split('  ',1)
        p=root/name
        require(p.resolve().is_relative_to(root) and not p.is_symlink() and name not in found,name)
        require(hashlib.sha256(p.read_bytes()).hexdigest()==digest,'File changed: '+name)
        found.add(name)
    require(len(found)==196 and sum(s.endswith('.lean') for s in found)==164,'Incomplete release')
    require({'verify.py','Explore.html','results.json','six/negative/TrueSum.lean.fail'}<=found,'Missing control')
    print('PASS 196 payload digests, including 164 Lean sources')
    return found

def smooth(n):
    if type(n)!=int or n<=0:return False
    for p in (2,3,5):
        while n%p==0:n//=p
    return n==1

def witness(n,terms,p,q,strict):
    require(terms and all(map(smooth,terms)) and len(terms)==len(set(terms)) and
            sum(terms)==n and q*max(terms)+int(strict)<=p*min(terms),'Invalid sum')

def record_checks(rows,manifest):
    names=set()
    counts={}
    for row in rows:
        path,name,scope=row['source'],row['theorem'],row['scope']
        require(path in manifest and name not in names,'Missing source or repeated theorem')
        names.add(name)
        counts[scope]=counts.get(scope,0)+1
        src=read(path)
        ns,decl=name.rsplit('.',1)
        require('namespace '+ns+'\n' in src and re.search(r'\btheorem '+re.escape(decl)+r'\b',src),name)
        require(bool(row['assumptions'])==(scope=='conditional'),'Mislabeled assumptions')
        if scope=='conditional':
            require(len(row['assumptions'])==(2 if name in ('Join.last7','Plateau.exactInterval') else 1),name)
            require(name not in ('Join.last7','Plateau.exactInterval') or
                    row['assumptions']==['Oct.Four.Initial','Join.Middle 11880262287'],name)
            if name in ('Oct.Four.tail','Oct.Tight.tail','Oct.Windows.tail'):
                arg='FiniteBands' if name=='Oct.Windows.tail' else 'Initial'
                require(row['assumptions']==[ns+'.'+arg] and 'def '+arg+' : Prop' in src and
                        re.search(r'theorem tail \(\w+ : '+arg+r'\)',src),name)
            elif decl=='tail65half':
                arg=re.search(r'theorem tail65half \((bands : [^\n]+)\)\n',src)
                require(arg and row['assumptions']==[arg[1]],name)
        if 'rule' in row:require(row['rule'] in ('inclusive','strict'),name)
        if scope=='complete':
            values=list(map(int,read(row['exceptions']).splitlines()))
            require(values==sorted(set(values)) and min(values)>0,name)
            require(len(values)==row['count'] and max(values)==row['last_exception'],name)
            require((name,tuple(row['ratio']),row['rule'],len(values),values[-1]) in
                    [('E43.result',(4,3),'inclusive',1547,85211),('E54.final',(5,4),'inclusive',72206,4820631)],name)
            if name=='E43.result':
                data=re.search(r'def ex : List Nat := \[([0-9, ]+)\]',read('four-thirds/Shared.lean'))[1]
                require(list(map(int,data.split(',')))==values,'4/3 list differs')
        if scope=='single_failure':
            p,q=row['ratio']
            require(f"theorem {decl} : ¬ Fits {p} {q} {int(row['rule']=='strict')} {row['target']} :=" in src,name)
        if scope=='single_threshold':
            p,q=row['critical_ratio']
            if name.startswith('First7.'):
                require([p,q]==[2560,2187] and row['target']==11880262287,name)
                require((name,row['rule'],row['comparison']) in
                    [('First7.closedRule','inclusive','>='),('First7.openRule','strict','>')],name)
            else:require((name,row['target'],p,q)==('Plateau.forced',1354,729,625),name)
        if scope=='finite_subset':
            data=read('six/lean/DescendData.lean')
            goals=[int(n) for n in re.findall(r'^\s*\((\d+),',data,re.M)]
            require(row['targets']==goals==sorted(set(goals)) and len(goals)==149,name)
            require(set(map(int,read('six/evidence/late7.txt').splitlines()))<=set(goals),name)
        if 'terms' in row:
            p,q=row.get('ratio') or row['critical_ratio']
            witness(row['target'],row['terms'],p,q,row['rule']=='strict')
            expected='['+','.join(map(str,row['terms']))+']'
            require(expected in re.sub(r'\s','',src),name)
    require(counts=={'complete':2,'single_failure':12,'witness':18,'single_threshold':3,
                     'finite_subset':1,'equivalence':1,'conditional':7},'Incomplete claim index')
    return {r['theorem']:r for r in rows}

def main():
    if not __debug__ or sys.version_info<(3,10):raise RuntimeError('Python 3.10+ without -O required')
    manifest=check_manifest()
    data=json.loads(read('results.json'))
    rows=data['results']
    claims=record_checks(rows,manifest)
    example=claims['Reject.First7Sum.atLimit']
    terms=example['terms']
    require(len(terms)==16 and 2187*max(terms)==2560*min(terms),'Not on the boundary')
    require(terms==json.loads(re.search(r'const terms=(\[.*?\]);',read('Explore.html'))[1]),'Graph differs')
    witness(69,[20,24,25],5,4,False)
    for mutate in ('assumptions','wrong_band','unnamed_band','terms','repeat','rule','target'):
        altered=copy.deepcopy(rows)
        by_name={r['theorem']:r for r in altered}
        if mutate=='assumptions':by_name['Join.last7']['assumptions'].pop()
        if mutate=='wrong_band':by_name['Oct.Tight.tail']['assumptions']=['Oct.Four.Initial']
        if mutate=='unnamed_band':by_name['Oct.StrictFinal.tail65half']['assumptions']=['bands']
        if mutate=='terms':by_name['Reject.First7Sum.atLimit']['terms'].pop()
        if mutate=='repeat':by_name['Reject.First7Sum.atLimit']['terms'][1]=terms[0]
        if mutate=='rule':by_name['First7.openRule']['rule']='inclusive'
        if mutate=='target':by_name['Reject.Seven.lastFails']['target']+=1
        try:record_checks(altered,manifest)
        except ValueError:pass
        else:raise RuntimeError('Failed to reject '+mutate)
    print('PASS 44 indexed claims, explicit sums and seven rejected mutations')
    for args in [['five-four/replay.py','--sources-only'],
                 ['five-four/check_E.py','five-four/lean/Lower54.lean','five-four/exceptions_54.txt'],
                 ['six/negative/descend.py','--check']]:
        subprocess.run([sys.executable,'-I','-B',*args],cwd=root,check=True)
    print('PASS release checks. No Lean compilation in this command.')
if __name__=='__main__':main()
