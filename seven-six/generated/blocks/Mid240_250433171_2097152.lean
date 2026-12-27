import Zone240_250433171_2097152_0_161
import Zone240_250433171_2097152_161_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_250433171_2097152
theorem rectangle : Rect 240 250433171 2097152 0 240 := (glue Zone240_250433171_2097152_0_161.covered Zone240_250433171_2097152_161_240.covered)
theorem covered : Span 60103961040 60607277520 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_250433171_2097152
