import Zone240_330124947_2097152_0_113
import Zone240_330124947_2097152_113_227
import Zone240_330124947_2097152_227_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_330124947_2097152
theorem rectangle : Rect 240 330124947 2097152 0 240 := (glue (glue Zone240_330124947_2097152_0_113.covered Zone240_330124947_2097152_113_227.covered) Zone240_330124947_2097152_227_240.covered)
theorem covered : Span 79229987280 79733303760 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_330124947_2097152
