import Zone60_214781587_2097152_0_30
import Zone60_214781587_2097152_30_59
import Zone60_214781587_2097152_59_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_214781587_2097152
theorem rectangle : Rect 60 214781587 2097152 0 60 := (glue (glue Zone60_214781587_2097152_0_30.covered Zone60_214781587_2097152_30_59.covered) Zone60_214781587_2097152_59_60.covered)
theorem covered : Span 12886895220 13012724340 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_214781587_2097152
