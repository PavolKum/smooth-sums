import Zone480_210587283_2097152_0_121
import Zone480_210587283_2097152_121_239
import Zone480_210587283_2097152_239_359
import Zone480_210587283_2097152_359_473
import Zone480_210587283_2097152_473_480
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid480_210587283_2097152
theorem rectangle : Rect 480 210587283 2097152 0 480 := (glue (glue (glue Zone480_210587283_2097152_0_121.covered Zone480_210587283_2097152_121_239.covered) (glue Zone480_210587283_2097152_239_359.covered Zone480_210587283_2097152_359_473.covered)) Zone480_210587283_2097152_473_480.covered)
theorem covered : Span 101081895840 102088528800 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid480_210587283_2097152
