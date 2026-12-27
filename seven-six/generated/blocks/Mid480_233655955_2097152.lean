import Zone480_233655955_2097152_0_83
import Zone480_233655955_2097152_83_163
import Zone480_233655955_2097152_163_247
import Zone480_233655955_2097152_247_323
import Zone480_233655955_2097152_323_407
import Zone480_233655955_2097152_407_480
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid480_233655955_2097152
theorem rectangle : Rect 480 233655955 2097152 0 480 := (glue (glue (glue Zone480_233655955_2097152_0_83.covered Zone480_233655955_2097152_83_163.covered) (glue Zone480_233655955_2097152_163_247.covered Zone480_233655955_2097152_247_323.covered)) (glue Zone480_233655955_2097152_323_407.covered Zone480_233655955_2097152_407_480.covered))
theorem covered : Span 112154858400 113161491360 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid480_233655955_2097152
