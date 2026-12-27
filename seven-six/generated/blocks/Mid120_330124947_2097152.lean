import Zone120_330124947_2097152_0_59
import Zone120_330124947_2097152_59_113
import Zone120_330124947_2097152_113_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_330124947_2097152
theorem rectangle : Rect 120 330124947 2097152 0 120 := (glue (glue Zone120_330124947_2097152_0_59.covered Zone120_330124947_2097152_59_113.covered) Zone120_330124947_2097152_113_120.covered)
theorem covered : Span 39614993640 39866651880 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_330124947_2097152
