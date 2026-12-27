import Zone60_365776531_2097152_0_39
import Zone60_365776531_2097152_39_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_365776531_2097152
theorem rectangle : Rect 60 365776531 2097152 0 60 := (glue Zone60_365776531_2097152_0_39.covered Zone60_365776531_2097152_39_60.covered)
theorem covered : Span 21946591860 22072420980 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_365776531_2097152
