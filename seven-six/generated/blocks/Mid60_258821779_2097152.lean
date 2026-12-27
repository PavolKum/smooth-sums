import Zone60_258821779_2097152_0_15
import Zone60_258821779_2097152_15_30
import Zone60_258821779_2097152_30_45
import Zone60_258821779_2097152_45_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_258821779_2097152
theorem rectangle : Rect 60 258821779 2097152 0 60 := (glue (glue Zone60_258821779_2097152_0_15.covered Zone60_258821779_2097152_15_30.covered) (glue Zone60_258821779_2097152_30_45.covered Zone60_258821779_2097152_45_60.covered))
theorem covered : Span 15529306740 15655135860 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_258821779_2097152
