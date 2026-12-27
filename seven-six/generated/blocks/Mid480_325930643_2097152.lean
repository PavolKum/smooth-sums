import Zone480_325930643_2097152_0_109
import Zone480_325930643_2097152_109_217
import Zone480_325930643_2097152_217_323
import Zone480_325930643_2097152_323_433
import Zone480_325930643_2097152_433_480
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid480_325930643_2097152
theorem rectangle : Rect 480 325930643 2097152 0 480 := (glue (glue (glue Zone480_325930643_2097152_0_109.covered Zone480_325930643_2097152_109_217.covered) (glue Zone480_325930643_2097152_217_323.covered Zone480_325930643_2097152_323_433.covered)) Zone480_325930643_2097152_433_480.covered)
theorem covered : Span 156446708640 157453341600 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid480_325930643_2097152
