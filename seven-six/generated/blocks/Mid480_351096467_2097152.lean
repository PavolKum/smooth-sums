import Zone480_351096467_2097152_0_119
import Zone480_351096467_2097152_119_233
import Zone480_351096467_2097152_233_347
import Zone480_351096467_2097152_347_461
import Zone480_351096467_2097152_461_480
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid480_351096467_2097152
theorem rectangle : Rect 480 351096467 2097152 0 480 := (glue (glue (glue Zone480_351096467_2097152_0_119.covered Zone480_351096467_2097152_119_233.covered) (glue Zone480_351096467_2097152_233_347.covered Zone480_351096467_2097152_347_461.covered)) Zone480_351096467_2097152_461_480.covered)
theorem covered : Span 168526304160 169532937120 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid480_351096467_2097152
