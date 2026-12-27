import Zone60_311250579_2097152_0_15
import Zone60_311250579_2097152_15_29
import Zone60_311250579_2097152_29_43
import Zone60_311250579_2097152_43_57
import Zone60_311250579_2097152_57_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_311250579_2097152
theorem rectangle : Rect 60 311250579 2097152 0 60 := (glue (glue (glue Zone60_311250579_2097152_0_15.covered Zone60_311250579_2097152_15_29.covered) (glue Zone60_311250579_2097152_29_43.covered Zone60_311250579_2097152_43_57.covered)) Zone60_311250579_2097152_57_60.covered)
theorem covered : Span 18675034740 18800863860 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_311250579_2097152
