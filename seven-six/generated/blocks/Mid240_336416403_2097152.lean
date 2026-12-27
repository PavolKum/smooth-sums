import Zone240_336416403_2097152_0_180
import Zone240_336416403_2097152_180_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_336416403_2097152
theorem rectangle : Rect 240 336416403 2097152 0 240 := (glue Zone240_336416403_2097152_0_180.covered Zone240_336416403_2097152_180_240.covered)
theorem covered : Span 80739936720 81243253200 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_336416403_2097152
