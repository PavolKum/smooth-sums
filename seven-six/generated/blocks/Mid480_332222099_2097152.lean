import Zone480_332222099_2097152_0_131
import Zone480_332222099_2097152_131_257
import Zone480_332222099_2097152_257_389
import Zone480_332222099_2097152_389_480
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid480_332222099_2097152
theorem rectangle : Rect 480 332222099 2097152 0 480 := (glue (glue Zone480_332222099_2097152_0_131.covered Zone480_332222099_2097152_131_257.covered) (glue Zone480_332222099_2097152_257_389.covered Zone480_332222099_2097152_389_480.covered))
theorem covered : Span 159466607520 160473240480 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid480_332222099_2097152
