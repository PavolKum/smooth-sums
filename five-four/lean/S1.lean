import S1P0
set_option autoImplicit false
set_option Elab.async false
set_option maxRecDepth 8192
set_option maxHeartbeats 0
namespace Seg
namespace S1
/-- slab 1: every integer of [7225344, 10838015] is representable -/
theorem cov (m : Nat) (a : 7225344 ≤ m) (b : m ≤ 10838015) (s : Sel false (m % 2^4)) : Close.Weak m 5 4 :=
  slabCov allOk (p0 uptoU0) m a b s
#print axioms cov
end S1
end Seg
