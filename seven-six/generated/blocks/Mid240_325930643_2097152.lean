import Zone240_325930643_2097152_0_89
import Zone240_325930643_2097152_89_169
import Zone240_325930643_2097152_169_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_325930643_2097152
theorem rectangle : Rect 240 325930643 2097152 0 240 := (glue (glue Zone240_325930643_2097152_0_89.covered Zone240_325930643_2097152_89_169.covered) Zone240_325930643_2097152_169_240.covered)
theorem covered : Span 78223354320 78726670800 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_325930643_2097152
