import Zone60_319639187_2097152_0_37
import Zone60_319639187_2097152_37_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_319639187_2097152
theorem rectangle : Rect 60 319639187 2097152 0 60 := (glue Zone60_319639187_2097152_0_37.covered Zone60_319639187_2097152_37_60.covered)
theorem covered : Span 19178351220 19304180340 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_319639187_2097152
