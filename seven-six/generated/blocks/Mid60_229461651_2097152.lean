import Zone60_229461651_2097152_0_15
import Zone60_229461651_2097152_15_31
import Zone60_229461651_2097152_31_47
import Zone60_229461651_2097152_47_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_229461651_2097152
theorem rectangle : Rect 60 229461651 2097152 0 60 := (glue (glue Zone60_229461651_2097152_0_15.covered Zone60_229461651_2097152_15_31.covered) (glue Zone60_229461651_2097152_31_47.covered Zone60_229461651_2097152_47_60.covered))
theorem covered : Span 13767699060 13893528180 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_229461651_2097152
