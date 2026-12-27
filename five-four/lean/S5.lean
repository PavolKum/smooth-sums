import S5P0
import S5P1
set_option autoImplicit false
set_option Elab.async false
set_option maxRecDepth 8192
set_option maxHeartbeats 0
namespace Seg
namespace S5
/-- slab 5: every odd integer of [36573184, 54857727] is representable -/
theorem cov (m : Nat) (a : 36573184 ≤ m) (b : m ≤ 54857727) (s : Sel true (m % 2^7)) : Close.Weak m 5 4 :=
  slabCov allOk (p1 (p0 uptoU0)) m a b s
#print axioms cov
end S5
end Seg
