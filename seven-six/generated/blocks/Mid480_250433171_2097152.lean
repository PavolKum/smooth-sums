import Zone480_250433171_2097152_0_161
import Zone480_250433171_2097152_161_317
import Zone480_250433171_2097152_317_479
import Zone480_250433171_2097152_479_480
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid480_250433171_2097152
theorem rectangle : Rect 480 250433171 2097152 0 480 := (glue (glue Zone480_250433171_2097152_0_161.covered Zone480_250433171_2097152_161_317.covered) (glue Zone480_250433171_2097152_317_479.covered Zone480_250433171_2097152_479_480.covered))
theorem covered : Span 120207922080 121214555040 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid480_250433171_2097152
