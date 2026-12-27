import Zone60_210587283_2097152_0_19
import Zone60_210587283_2097152_19_38
import Zone60_210587283_2097152_38_58
import Zone60_210587283_2097152_58_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_210587283_2097152
theorem rectangle : Rect 60 210587283 2097152 0 60 := (glue (glue Zone60_210587283_2097152_0_19.covered Zone60_210587283_2097152_19_38.covered) (glue Zone60_210587283_2097152_38_58.covered Zone60_210587283_2097152_58_60.covered))
theorem covered : Span 12635236980 12761066100 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_210587283_2097152
