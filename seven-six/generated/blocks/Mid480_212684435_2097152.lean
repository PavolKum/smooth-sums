import Zone480_212684435_2097152_0_157
import Zone480_212684435_2097152_157_307
import Zone480_212684435_2097152_307_457
import Zone480_212684435_2097152_457_480
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid480_212684435_2097152
theorem rectangle : Rect 480 212684435 2097152 0 480 := (glue (glue Zone480_212684435_2097152_0_157.covered Zone480_212684435_2097152_157_307.covered) (glue Zone480_212684435_2097152_307_457.covered Zone480_212684435_2097152_457_480.covered))
theorem covered : Span 102088528800 103095161760 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid480_212684435_2097152
