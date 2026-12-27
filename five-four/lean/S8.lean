import S8P0
set_option autoImplicit false
set_option Elab.async false
set_option maxRecDepth 8192
set_option maxHeartbeats 0
namespace Seg
namespace S8
/-- slab 8: every odd integer of [123424768, 134217727] is representable -/
theorem cov (m : Nat) (a : 123424768 ≤ m) (b : m ≤ 134217727) (s : Sel true (m % 2^6)) : Close.Weak m 5 4 :=
  slabCov allOk (p0 uptoU0) m a b s
#print axioms cov
end S8
end Seg
