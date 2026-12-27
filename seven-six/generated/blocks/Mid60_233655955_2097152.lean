import Zone60_233655955_2097152_0_13
import Zone60_233655955_2097152_13_26
import Zone60_233655955_2097152_26_39
import Zone60_233655955_2097152_39_52
import Zone60_233655955_2097152_52_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_233655955_2097152
theorem rectangle : Rect 60 233655955 2097152 0 60 := (glue (glue (glue Zone60_233655955_2097152_0_13.covered Zone60_233655955_2097152_13_26.covered) (glue Zone60_233655955_2097152_26_39.covered Zone60_233655955_2097152_39_52.covered)) Zone60_233655955_2097152_52_60.covered)
theorem covered : Span 14019357300 14145186420 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_233655955_2097152
