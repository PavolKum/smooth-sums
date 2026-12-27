import Zone120_351096467_2097152_0_61
import Zone120_351096467_2097152_61_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_351096467_2097152
theorem rectangle : Rect 120 351096467 2097152 0 120 := (glue Zone120_351096467_2097152_0_61.covered Zone120_351096467_2097152_61_120.covered)
theorem covered : Span 42131576040 42383234280 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_351096467_2097152
