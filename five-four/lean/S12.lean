import S12P0
set_option autoImplicit false
set_option Elab.async false
set_option maxRecDepth 8192
set_option maxHeartbeats 0
namespace Seg
namespace S12
/-- slab 12: every odd integer of [452984832, 511134528] is representable -/
theorem cov (m : Nat) (a : 452984832 ≤ m) (b : m ≤ 511134528) (s : Sel true (m % 2^7)) : Close.Weak m 5 4 :=
  slabCov allOk (p0 uptoU0) m a b s
#print axioms cov
end S12
end Seg
