import Zone480_340610707_2097152_0_109
import Zone480_340610707_2097152_109_223
import Zone480_340610707_2097152_223_331
import Zone480_340610707_2097152_331_439
import Zone480_340610707_2097152_439_480
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid480_340610707_2097152
theorem rectangle : Rect 480 340610707 2097152 0 480 := (glue (glue (glue Zone480_340610707_2097152_0_109.covered Zone480_340610707_2097152_109_223.covered) (glue Zone480_340610707_2097152_223_331.covered Zone480_340610707_2097152_331_439.covered)) Zone480_340610707_2097152_439_480.covered)
theorem covered : Span 163493139360 164499772320 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid480_340610707_2097152
