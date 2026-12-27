import Zone240_216878739_2097152_0_95
import Zone240_216878739_2097152_95_187
import Zone240_216878739_2097152_187_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_216878739_2097152
theorem rectangle : Rect 240 216878739 2097152 0 240 := (glue (glue Zone240_216878739_2097152_0_95.covered Zone240_216878739_2097152_95_187.covered) Zone240_216878739_2097152_187_240.covered)
theorem covered : Span 52050897360 52554213840 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_216878739_2097152
