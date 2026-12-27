"""Cost model and hints for the Lean checker. Output order may be arbitrary."""
from math import gcd
from itertools import accumulate
from points import allowed

def order(w):
    """Unusual valuations first. Leave a tail with large common factors."""
    if not w:return []
    g=gcd(*w)
    if len(w)<=1:return list(w)
    # Seek the cheapest round of subdivision.
    choices=[]
    for p in (2,3,5):
        x=[v for v in w if v%(p*g)]
        if 0<len(x)<len(w):
            choices.append((len(x),-p,x))
    if not choices:return sorted(w,reverse=True)
    _,_,x=min(choices)
    return sorted(x,reverse=True)+order(tuple(v for v in w if v not in x))

