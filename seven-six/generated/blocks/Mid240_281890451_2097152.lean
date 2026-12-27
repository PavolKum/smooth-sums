import Zone240_281890451_2097152_0_53
import Zone240_281890451_2097152_53_107
import Zone240_281890451_2097152_107_161
import Zone240_281890451_2097152_161_211
import Zone240_281890451_2097152_211_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_281890451_2097152
theorem rectangle : Rect 240 281890451 2097152 0 240 := (glue (glue (glue Zone240_281890451_2097152_0_53.covered Zone240_281890451_2097152_53_107.covered) (glue Zone240_281890451_2097152_107_161.covered Zone240_281890451_2097152_161_211.covered)) Zone240_281890451_2097152_211_240.covered)
theorem covered : Span 67653708240 68157024720 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_281890451_2097152
