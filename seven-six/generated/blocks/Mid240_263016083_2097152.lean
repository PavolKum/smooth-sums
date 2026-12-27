import Zone240_263016083_2097152_0_157
import Zone240_263016083_2097152_157_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_263016083_2097152
theorem rectangle : Rect 240 263016083 2097152 0 240 := (glue Zone240_263016083_2097152_0_157.covered Zone240_263016083_2097152_157_240.covered)
theorem covered : Span 63123859920 63627176400 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_263016083_2097152
