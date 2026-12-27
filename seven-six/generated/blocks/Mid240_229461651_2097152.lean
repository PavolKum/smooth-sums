import Zone240_229461651_2097152_0_125
import Zone240_229461651_2097152_125_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_229461651_2097152
theorem rectangle : Rect 240 229461651 2097152 0 240 := (glue Zone240_229461651_2097152_0_125.covered Zone240_229461651_2097152_125_240.covered)
theorem covered : Span 55070796240 55574112720 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_229461651_2097152
