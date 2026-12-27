import Zone60_271404691_2097152_0_21
import Zone60_271404691_2097152_21_42
import Zone60_271404691_2097152_42_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_271404691_2097152
theorem rectangle : Rect 60 271404691 2097152 0 60 := (glue (glue Zone60_271404691_2097152_0_21.covered Zone60_271404691_2097152_21_42.covered) Zone60_271404691_2097152_42_60.covered)
theorem covered : Span 16284281460 16410110580 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_271404691_2097152
