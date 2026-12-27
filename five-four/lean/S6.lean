import S6P0
import S6P1
set_option autoImplicit false
set_option Elab.async false
set_option maxRecDepth 8192
set_option maxHeartbeats 0
namespace Seg
namespace S6
/-- slab 6: every odd integer of [54857728, 82284543] is representable -/
theorem cov (m : Nat) (a : 54857728 ≤ m) (b : m ≤ 82284543) (s : Sel true (m % 2^7)) : Close.Weak m 5 4 :=
  slabCov allOk (p1 (p0 uptoU0)) m a b s
#print axioms cov
end S6
end Seg
