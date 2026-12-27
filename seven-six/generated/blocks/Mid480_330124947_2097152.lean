import Zone480_330124947_2097152_0_143
import Zone480_330124947_2097152_143_287
import Zone480_330124947_2097152_287_433
import Zone480_330124947_2097152_433_480
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid480_330124947_2097152
theorem rectangle : Rect 480 330124947 2097152 0 480 := (glue (glue Zone480_330124947_2097152_0_143.covered Zone480_330124947_2097152_143_287.covered) (glue Zone480_330124947_2097152_287_433.covered Zone480_330124947_2097152_433_480.covered))
theorem covered : Span 158459974560 159466607520 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid480_330124947_2097152
