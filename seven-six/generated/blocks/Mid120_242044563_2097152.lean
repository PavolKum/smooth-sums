import Zone120_242044563_2097152_0_51
import Zone120_242044563_2097152_51_103
import Zone120_242044563_2097152_103_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_242044563_2097152
theorem rectangle : Rect 120 242044563 2097152 0 120 := (glue (glue Zone120_242044563_2097152_0_51.covered Zone120_242044563_2097152_51_103.covered) Zone120_242044563_2097152_103_120.covered)
theorem covered : Span 29045347560 29297005800 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_242044563_2097152
