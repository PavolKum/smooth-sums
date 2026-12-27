"""Split the bounded exponent check into Lean modules at declaration boundaries."""
from pathlib import Path
def pieces(path):
    s=path.read_text(encoding='utf8')
    header,headerRows=s.split('theorem row0 :',1)
    rows,final=('theorem row0 :'+headerRows).split('theorem finite :',1)
    rows=[line for line in rows.splitlines() if line.strip()]
    if len(rows)!=39 or not all(v.startswith('theorem row'+str(i)+' :') for i,v in enumerate(rows)):
        raise ValueError('lost finite check')
    result=[('GapDefs',(header+'end Plateau\n').encode())]
    prev='GapDefs'
    for i in range(0,len(rows),2):
        body=f'import {prev}\nset_option maxHeartbeats 6000000\nset_option maxRecDepth 8192\nnamespace Plateau\n'
        body+='\n'.join(rows[i:i+2])+'\nend Plateau\n'
        prev=f'GapRow{i}'
        result.append((prev,body.encode()))
    text=header.split('namespace Plateau')[0].replace('import Join',f'import {prev}')
    text+='namespace Plateau\nopen Oct\ntheorem finite :'+final
    result.append(('Gap',text.encode()))
    return result
