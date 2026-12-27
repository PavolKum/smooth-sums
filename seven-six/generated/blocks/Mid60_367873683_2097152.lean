import Zone60_367873683_2097152_0_20
import Zone60_367873683_2097152_20_41
import Zone60_367873683_2097152_41_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_367873683_2097152
theorem rectangle : Rect 60 367873683 2097152 0 60 := (glue (glue Zone60_367873683_2097152_0_20.covered Zone60_367873683_2097152_20_41.covered) Zone60_367873683_2097152_41_60.covered)
theorem covered : Span 22072420980 22198250100 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_367873683_2097152
