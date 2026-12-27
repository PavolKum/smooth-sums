import S11P0
import S11P1
import S11P2
import S11P3
set_option autoImplicit false
set_option Elab.async false
set_option maxRecDepth 8192
set_option maxHeartbeats 0
namespace Seg
namespace S11
/-- slab 11: every odd integer of [301989888, 452984831] is representable -/
theorem cov (m : Nat) (a : 301989888 ≤ m) (b : m ≤ 452984831) (s : Sel true (m % 2^9)) : Close.Weak m 5 4 :=
  slabCov allOk (p3 (p2 (p1 (p0 uptoU0)))) m a b s
#print axioms cov
end S11
end Seg
