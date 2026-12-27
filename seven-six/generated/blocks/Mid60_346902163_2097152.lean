import Zone60_346902163_2097152_0_38
import Zone60_346902163_2097152_38_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_346902163_2097152
theorem rectangle : Rect 60 346902163 2097152 0 60 := (glue Zone60_346902163_2097152_0_38.covered Zone60_346902163_2097152_38_60.covered)
theorem covered : Span 20814129780 20939958900 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_346902163_2097152
