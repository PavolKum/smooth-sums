import Zone120_325930643_2097152_0_113
import Zone120_325930643_2097152_113_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_325930643_2097152
theorem rectangle : Rect 120 325930643 2097152 0 120 := (glue Zone120_325930643_2097152_0_113.covered Zone120_325930643_2097152_113_120.covered)
theorem covered : Span 39111677160 39363335400 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_325930643_2097152
