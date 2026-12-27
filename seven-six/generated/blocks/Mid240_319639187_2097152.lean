import Zone240_319639187_2097152_0_133
import Zone240_319639187_2097152_133_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_319639187_2097152
theorem rectangle : Rect 240 319639187 2097152 0 240 := (glue Zone240_319639187_2097152_0_133.covered Zone240_319639187_2097152_133_240.covered)
theorem covered : Span 76713404880 77216721360 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_319639187_2097152
