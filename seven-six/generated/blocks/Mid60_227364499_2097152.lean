import Zone60_227364499_2097152_0_24
import Zone60_227364499_2097152_24_47
import Zone60_227364499_2097152_47_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_227364499_2097152
theorem rectangle : Rect 60 227364499 2097152 0 60 := (glue (glue Zone60_227364499_2097152_0_24.covered Zone60_227364499_2097152_24_47.covered) Zone60_227364499_2097152_47_60.covered)
theorem covered : Span 13641869940 13767699060 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_227364499_2097152
