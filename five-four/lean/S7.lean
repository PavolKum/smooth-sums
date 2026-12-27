import S7P0
set_option autoImplicit false
set_option Elab.async false
set_option maxRecDepth 8192
set_option maxHeartbeats 0
namespace Seg
namespace S7
/-- slab 7: every odd integer of [82284544, 123424767] is representable -/
theorem cov (m : Nat) (a : 82284544 ≤ m) (b : m ≤ 123424767) (s : Sel true (m % 2^6)) : Close.Weak m 5 4 :=
  slabCov allOk (p0 uptoU0) m a b s
#print axioms cov
end S7
end Seg
