import Zone480_225267347_2097152_0_173
import Zone480_225267347_2097152_173_347
import Zone480_225267347_2097152_347_480
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid480_225267347_2097152
theorem rectangle : Rect 480 225267347 2097152 0 480 := (glue (glue Zone480_225267347_2097152_0_173.covered Zone480_225267347_2097152_173_347.covered) Zone480_225267347_2097152_347_480.covered)
theorem covered : Span 108128326560 109134959520 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid480_225267347_2097152
