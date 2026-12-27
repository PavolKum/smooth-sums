import Zone60_242044563_2097152_0_14
import Zone60_242044563_2097152_14_27
import Zone60_242044563_2097152_27_41
import Zone60_242044563_2097152_41_54
import Zone60_242044563_2097152_54_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_242044563_2097152
theorem rectangle : Rect 60 242044563 2097152 0 60 := (glue (glue (glue Zone60_242044563_2097152_0_14.covered Zone60_242044563_2097152_14_27.covered) (glue Zone60_242044563_2097152_27_41.covered Zone60_242044563_2097152_41_54.covered)) Zone60_242044563_2097152_54_60.covered)
theorem covered : Span 14522673780 14648502900 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_242044563_2097152
