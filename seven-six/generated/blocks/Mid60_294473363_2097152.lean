import Zone60_294473363_2097152_0_13
import Zone60_294473363_2097152_13_27
import Zone60_294473363_2097152_27_41
import Zone60_294473363_2097152_41_54
import Zone60_294473363_2097152_54_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_294473363_2097152
theorem rectangle : Rect 60 294473363 2097152 0 60 := (glue (glue (glue Zone60_294473363_2097152_0_13.covered Zone60_294473363_2097152_13_27.covered) (glue Zone60_294473363_2097152_27_41.covered Zone60_294473363_2097152_41_54.covered)) Zone60_294473363_2097152_54_60.covered)
theorem covered : Span 17668401780 17794230900 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_294473363_2097152
