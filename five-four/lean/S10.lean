import S10P0
import S10P1
set_option autoImplicit false
set_option Elab.async false
set_option maxRecDepth 8192
set_option maxHeartbeats 0
namespace Seg
namespace S10
/-- slab 10: every odd integer of [201326592, 301989887] is representable -/
theorem cov (m : Nat) (a : 201326592 ≤ m) (b : m ≤ 301989887) (s : Sel true (m % 2^8)) : Close.Weak m 5 4 :=
  slabCov allOk (p1 (p0 uptoU0)) m a b s
#print axioms cov
end S10
end Seg
