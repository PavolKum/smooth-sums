import Zone480_328027795_2097152_0_113
import Zone480_328027795_2097152_113_227
import Zone480_328027795_2097152_227_341
import Zone480_328027795_2097152_341_451
import Zone480_328027795_2097152_451_480
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid480_328027795_2097152
theorem rectangle : Rect 480 328027795 2097152 0 480 := (glue (glue (glue Zone480_328027795_2097152_0_113.covered Zone480_328027795_2097152_113_227.covered) (glue Zone480_328027795_2097152_227_341.covered Zone480_328027795_2097152_341_451.covered)) Zone480_328027795_2097152_451_480.covered)
theorem covered : Span 157453341600 158459974560 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid480_328027795_2097152
