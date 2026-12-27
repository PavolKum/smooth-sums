import Zone240_227364499_2097152_0_155
import Zone240_227364499_2097152_155_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_227364499_2097152
theorem rectangle : Rect 240 227364499 2097152 0 240 := (glue Zone240_227364499_2097152_0_155.covered Zone240_227364499_2097152_155_240.covered)
theorem covered : Span 54567479760 55070796240 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_227364499_2097152
