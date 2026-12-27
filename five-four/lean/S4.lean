import S4P0
set_option autoImplicit false
set_option Elab.async false
set_option maxRecDepth 8192
set_option maxHeartbeats 0
namespace Seg
namespace S4
/-- slab 4: every odd integer of [24383488, 36573183] is representable -/
theorem cov (m : Nat) (a : 24383488 ≤ m) (b : m ≤ 36573183) (s : Sel true (m % 2^6)) : Close.Weak m 5 4 :=
  slabCov allOk (p0 uptoU0) m a b s
#print axioms cov
end S4
end Seg
