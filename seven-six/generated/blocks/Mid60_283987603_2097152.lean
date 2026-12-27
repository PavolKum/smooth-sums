import Zone60_283987603_2097152_0_25
import Zone60_283987603_2097152_25_50
import Zone60_283987603_2097152_50_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_283987603_2097152
theorem rectangle : Rect 60 283987603 2097152 0 60 := (glue (glue Zone60_283987603_2097152_0_25.covered Zone60_283987603_2097152_25_50.covered) Zone60_283987603_2097152_50_60.covered)
theorem covered : Span 17039256180 17165085300 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_283987603_2097152
