import Zone240_328027795_2097152_0_89
import Zone240_328027795_2097152_89_173
import Zone240_328027795_2097152_173_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_328027795_2097152
theorem rectangle : Rect 240 328027795 2097152 0 240 := (glue (glue Zone240_328027795_2097152_0_89.covered Zone240_328027795_2097152_89_173.covered) Zone240_328027795_2097152_173_240.covered)
theorem covered : Span 78726670800 79229987280 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_328027795_2097152
