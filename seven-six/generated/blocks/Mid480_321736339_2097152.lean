import Zone480_321736339_2097152_0_113
import Zone480_321736339_2097152_113_227
import Zone480_321736339_2097152_227_343
import Zone480_321736339_2097152_343_457
import Zone480_321736339_2097152_457_480
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid480_321736339_2097152
theorem rectangle : Rect 480 321736339 2097152 0 480 := (glue (glue (glue Zone480_321736339_2097152_0_113.covered Zone480_321736339_2097152_113_227.covered) (glue Zone480_321736339_2097152_227_343.covered Zone480_321736339_2097152_343_457.covered)) Zone480_321736339_2097152_457_480.covered)
theorem covered : Span 154433442720 155440075680 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid480_321736339_2097152
