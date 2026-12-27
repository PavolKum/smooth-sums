import Zone240_298667667_2097152_0_83
import Zone240_298667667_2097152_83_163
import Zone240_298667667_2097152_163_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_298667667_2097152
theorem rectangle : Rect 240 298667667 2097152 0 240 := (glue (glue Zone240_298667667_2097152_0_83.covered Zone240_298667667_2097152_83_163.covered) Zone240_298667667_2097152_163_240.covered)
theorem covered : Span 71680240080 72183556560 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_298667667_2097152
