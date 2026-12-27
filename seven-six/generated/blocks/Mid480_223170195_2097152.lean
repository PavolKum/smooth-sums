import Zone480_223170195_2097152_0_149
import Zone480_223170195_2097152_149_289
import Zone480_223170195_2097152_289_437
import Zone480_223170195_2097152_437_480
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid480_223170195_2097152
theorem rectangle : Rect 480 223170195 2097152 0 480 := (glue (glue Zone480_223170195_2097152_0_149.covered Zone480_223170195_2097152_149_289.covered) (glue Zone480_223170195_2097152_289_437.covered Zone480_223170195_2097152_437_480.covered))
theorem covered : Span 107121693600 108128326560 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid480_223170195_2097152
