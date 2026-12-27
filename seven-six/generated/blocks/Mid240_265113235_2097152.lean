import Zone240_265113235_2097152_0_169
import Zone240_265113235_2097152_169_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_265113235_2097152
theorem rectangle : Rect 240 265113235 2097152 0 240 := (glue Zone240_265113235_2097152_0_169.covered Zone240_265113235_2097152_169_240.covered)
theorem covered : Span 63627176400 64130492880 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_265113235_2097152
