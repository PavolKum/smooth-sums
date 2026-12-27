import Zone480_263016083_2097152_0_143
import Zone480_263016083_2097152_143_283
import Zone480_263016083_2097152_283_421
import Zone480_263016083_2097152_421_480
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid480_263016083_2097152
theorem rectangle : Rect 480 263016083 2097152 0 480 := (glue (glue Zone480_263016083_2097152_0_143.covered Zone480_263016083_2097152_143_283.covered) (glue Zone480_263016083_2097152_283_421.covered Zone480_263016083_2097152_421_480.covered))
theorem covered : Span 126247719840 127254352800 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid480_263016083_2097152
