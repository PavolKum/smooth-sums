import Zone60_363679379_2097152_0_47
import Zone60_363679379_2097152_47_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_363679379_2097152
theorem rectangle : Rect 60 363679379 2097152 0 60 := (glue Zone60_363679379_2097152_0_47.covered Zone60_363679379_2097152_47_60.covered)
theorem covered : Span 21820762740 21946591860 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_363679379_2097152
