import S0P0
set_option autoImplicit false
set_option Elab.async false
set_option maxRecDepth 8192
set_option maxHeartbeats 0
namespace Seg
namespace S0
/-- slab 0: every integer of [4820632, 7225343] is representable -/
theorem cov (m : Nat) (a : 4820632 ≤ m) (b : m ≤ 7225343) (s : Sel false (m % 2^4)) : Close.Weak m 5 4 :=
  slabCov allOk (p0 uptoU0) m a b s
#print axioms cov
end S0
end Seg
