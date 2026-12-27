import Zone240_248336019_2097152_0_169
import Zone240_248336019_2097152_169_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_248336019_2097152
theorem rectangle : Rect 240 248336019 2097152 0 240 := (glue Zone240_248336019_2097152_0_169.covered Zone240_248336019_2097152_169_240.covered)
theorem covered : Span 59600644560 60103961040 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_248336019_2097152
