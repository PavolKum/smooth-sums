import Zone240_210587283_2097152_0_71
import Zone240_210587283_2097152_71_139
import Zone240_210587283_2097152_139_209
import Zone240_210587283_2097152_209_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_210587283_2097152
theorem rectangle : Rect 240 210587283 2097152 0 240 := (glue (glue Zone240_210587283_2097152_0_71.covered Zone240_210587283_2097152_71_139.covered) (glue Zone240_210587283_2097152_139_209.covered Zone240_210587283_2097152_209_240.covered))
theorem covered : Span 50540947920 51044264400 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_210587283_2097152
