import Zone120_340610707_2097152_0_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_340610707_2097152
theorem rectangle : Rect 120 340610707 2097152 0 120 := Zone120_340610707_2097152_0_120.covered
theorem covered : Span 40873284840 41124943080 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_340610707_2097152
