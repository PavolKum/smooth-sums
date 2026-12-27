import Zone240_365776531_2097152_0_180
import Zone240_365776531_2097152_180_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_365776531_2097152
theorem rectangle : Rect 240 365776531 2097152 0 240 := (glue Zone240_365776531_2097152_0_180.covered Zone240_365776531_2097152_180_240.covered)
theorem covered : Span 87786367440 88289683920 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_365776531_2097152
