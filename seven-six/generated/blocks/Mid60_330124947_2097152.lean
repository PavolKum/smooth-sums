import Zone60_330124947_2097152_0_17
import Zone60_330124947_2097152_17_33
import Zone60_330124947_2097152_33_49
import Zone60_330124947_2097152_49_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_330124947_2097152
theorem rectangle : Rect 60 330124947 2097152 0 60 := (glue (glue Zone60_330124947_2097152_0_17.covered Zone60_330124947_2097152_17_33.covered) (glue Zone60_330124947_2097152_33_49.covered Zone60_330124947_2097152_49_60.covered))
theorem covered : Span 19807496820 19933325940 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_330124947_2097152
