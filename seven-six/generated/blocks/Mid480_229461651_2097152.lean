import Zone480_229461651_2097152_0_139
import Zone480_229461651_2097152_139_281
import Zone480_229461651_2097152_281_419
import Zone480_229461651_2097152_419_480
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid480_229461651_2097152
theorem rectangle : Rect 480 229461651 2097152 0 480 := (glue (glue Zone480_229461651_2097152_0_139.covered Zone480_229461651_2097152_139_281.covered) (glue Zone480_229461651_2097152_281_419.covered Zone480_229461651_2097152_419_480.covered))
theorem covered : Span 110141592480 111148225440 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid480_229461651_2097152
