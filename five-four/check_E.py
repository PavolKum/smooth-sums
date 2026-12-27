"""Compare the decimal list with the Lean bitmask. Final54 proves the count independently."""
import sys, re, hashlib
if not __debug__: raise RuntimeError("Run without -O")
from pathlib import Path

src = Path(sys.argv[1]).read_text(encoding='utf8')
exc = [int(t) for t in Path(sys.argv[2]).read_text().split()]
blocks = {int(m[1]): int(m[2], 16) for m in re.finditer(r'^def blk(\d+) : Nat := 0x([0-9a-f]+)$', src, flags=re.M)}
edef = re.search(r'^def E : Nat := (.+)$', src, flags=re.M)[1]
# the definition must be exactly blk0 ||| (blk1 <<< 65536) ||| ... in order
expect = 'blk0'
for j in range(1, len(blocks)):
    expect = f'({expect} ||| (blk{j} <<< {j * 65536}))'
assert edef == expect, 'E is not the plain OR of shifted blocks'
assert sorted(blocks) == list(range(len(blocks)))
E = 0
for j, b in blocks.items():
    assert b < 1 << 65536
    E |= b << (j * 65536)
bits = []
x = E
while x:
    low = x & -x
    bits.append(low.bit_length() - 1)
    x ^= low
canon = ('\n'.join(map(str, bits)) + '\n').encode()
print('set bits', len(bits), 'first', bits[0], 'last', bits[-1], 'sum', sum(bits))
print('sha256 of the list rebuilt from E (decimal, LF):', hashlib.sha256(canon).hexdigest())
print('equal to the exception file:', bits == exc)
assert bits == exc and len(bits) == 72206 and bits[-1] == 4820631 and bits[0] == 7
print('1, 2, 3 are not exceptions:', all(not (E >> k) & 1 for k in (1, 2, 3)))
