import Zone240_198004371_2097152_0_97
import Zone240_198004371_2097152_97_193
import Zone240_198004371_2097152_193_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_198004371_2097152
theorem rectangle : Rect 240 198004371 2097152 0 240 := (glue (glue Zone240_198004371_2097152_0_97.covered Zone240_198004371_2097152_97_193.covered) Zone240_198004371_2097152_193_240.covered)
theorem covered : Span 47521049040 48024365520 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_198004371_2097152
