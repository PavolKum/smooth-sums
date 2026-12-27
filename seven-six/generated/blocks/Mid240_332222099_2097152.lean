import Zone240_332222099_2097152_0_151
import Zone240_332222099_2097152_151_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_332222099_2097152
theorem rectangle : Rect 240 332222099 2097152 0 240 := (glue Zone240_332222099_2097152_0_151.covered Zone240_332222099_2097152_151_240.covered)
theorem covered : Span 79733303760 80236620240 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_332222099_2097152
