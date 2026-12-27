import S2P0
set_option autoImplicit false
set_option Elab.async false
set_option maxRecDepth 8192
set_option maxHeartbeats 0
namespace Seg
namespace S2
/-- slab 2: every odd integer of [10838016, 16257023] is representable -/
theorem cov (m : Nat) (a : 10838016 ≤ m) (b : m ≤ 16257023) (s : Sel true (m % 2^5)) : Close.Weak m 5 4 :=
  slabCov allOk (p0 uptoU0) m a b s
#print axioms cov
end S2
end Seg
