import Zone240_372067987_2097152_0_83
import Zone240_372067987_2097152_83_169
import Zone240_372067987_2097152_169_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_372067987_2097152
theorem rectangle : Rect 240 372067987 2097152 0 240 := (glue (glue Zone240_372067987_2097152_0_83.covered Zone240_372067987_2097152_83_169.covered) Zone240_372067987_2097152_169_240.covered)
theorem covered : Span 89296316880 89799633360 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_372067987_2097152
