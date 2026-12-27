import Zone480_227364499_2097152_0_180
import Zone480_227364499_2097152_180_360
import Zone480_227364499_2097152_360_480
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid480_227364499_2097152
theorem rectangle : Rect 480 227364499 2097152 0 480 := (glue (glue Zone480_227364499_2097152_0_180.covered Zone480_227364499_2097152_180_360.covered) Zone480_227364499_2097152_360_480.covered)
theorem covered : Span 109134959520 110141592480 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid480_227364499_2097152
