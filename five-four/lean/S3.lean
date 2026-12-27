import S3P0
set_option autoImplicit false
set_option Elab.async false
set_option maxRecDepth 8192
set_option maxHeartbeats 0
namespace Seg
namespace S3
/-- slab 3: every odd integer of [16257024, 24383487] is representable -/
theorem cov (m : Nat) (a : 16257024 ≤ m) (b : m ≤ 24383487) (s : Sel true (m % 2^5)) : Close.Weak m 5 4 :=
  slabCov allOk (p0 uptoU0) m a b s
#print axioms cov
end S3
end Seg
