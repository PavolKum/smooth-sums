import Zone480_336416403_2097152_0_97
import Zone480_336416403_2097152_97_191
import Zone480_336416403_2097152_191_283
import Zone480_336416403_2097152_283_377
import Zone480_336416403_2097152_377_469
import Zone480_336416403_2097152_469_480
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid480_336416403_2097152
theorem rectangle : Rect 480 336416403 2097152 0 480 := (glue (glue (glue Zone480_336416403_2097152_0_97.covered Zone480_336416403_2097152_97_191.covered) (glue Zone480_336416403_2097152_191_283.covered Zone480_336416403_2097152_283_377.covered)) (glue Zone480_336416403_2097152_377_469.covered Zone480_336416403_2097152_469_480.covered))
theorem covered : Span 161479873440 162486506400 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid480_336416403_2097152
