import Zone120_254627475_2097152_0_57
import Zone120_254627475_2097152_57_113
import Zone120_254627475_2097152_113_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_254627475_2097152
theorem rectangle : Rect 120 254627475 2097152 0 120 := (glue (glue Zone120_254627475_2097152_0_57.covered Zone120_254627475_2097152_57_113.covered) Zone120_254627475_2097152_113_120.covered)
theorem covered : Span 30555297000 30806955240 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_254627475_2097152
