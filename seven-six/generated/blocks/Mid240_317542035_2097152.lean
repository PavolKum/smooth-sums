import Zone240_317542035_2097152_0_163
import Zone240_317542035_2097152_163_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_317542035_2097152
theorem rectangle : Rect 240 317542035 2097152 0 240 := (glue Zone240_317542035_2097152_0_163.covered Zone240_317542035_2097152_163_240.covered)
theorem covered : Span 76210088400 76713404880 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_317542035_2097152
