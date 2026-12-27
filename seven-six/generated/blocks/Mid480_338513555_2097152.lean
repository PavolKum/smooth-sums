import Zone480_338513555_2097152_0_101
import Zone480_338513555_2097152_101_197
import Zone480_338513555_2097152_197_293
import Zone480_338513555_2097152_293_391
import Zone480_338513555_2097152_391_480
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid480_338513555_2097152
theorem rectangle : Rect 480 338513555 2097152 0 480 := (glue (glue (glue Zone480_338513555_2097152_0_101.covered Zone480_338513555_2097152_101_197.covered) (glue Zone480_338513555_2097152_197_293.covered Zone480_338513555_2097152_293_391.covered)) Zone480_338513555_2097152_391_480.covered)
theorem covered : Span 162486506400 163493139360 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid480_338513555_2097152
