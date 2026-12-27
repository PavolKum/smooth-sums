import Zone120_286084755_2097152_0_47
import Zone120_286084755_2097152_47_93
import Zone120_286084755_2097152_93_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_286084755_2097152
theorem rectangle : Rect 120 286084755 2097152 0 120 := (glue (glue Zone120_286084755_2097152_0_47.covered Zone120_286084755_2097152_47_93.covered) Zone120_286084755_2097152_93_120.covered)
theorem covered : Span 34330170600 34581828840 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_286084755_2097152
