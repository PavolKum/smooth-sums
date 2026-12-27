import S9P0
set_option autoImplicit false
set_option Elab.async false
set_option maxRecDepth 8192
set_option maxHeartbeats 0
namespace Seg
namespace S9
/-- slab 9: every odd integer of [134217728, 201326591] is representable -/
theorem cov (m : Nat) (a : 134217728 ≤ m) (b : m ≤ 201326591) (s : Sel true (m % 2^6)) : Close.Weak m 5 4 :=
  slabCov allOk (p0 uptoU0) m a b s
#print axioms cov
end S9
end Seg
