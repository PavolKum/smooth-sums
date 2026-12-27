import Zone60_265113235_2097152_0_25
import Zone60_265113235_2097152_25_49
import Zone60_265113235_2097152_49_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_265113235_2097152
theorem rectangle : Rect 60 265113235 2097152 0 60 := (glue (glue Zone60_265113235_2097152_0_25.covered Zone60_265113235_2097152_25_49.covered) Zone60_265113235_2097152_49_60.covered)
theorem covered : Span 15906794100 16032623220 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_265113235_2097152
