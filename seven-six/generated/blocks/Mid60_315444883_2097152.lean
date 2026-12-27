import Zone60_315444883_2097152_0_31
import Zone60_315444883_2097152_31_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_315444883_2097152
theorem rectangle : Rect 60 315444883 2097152 0 60 := (glue Zone60_315444883_2097152_0_31.covered Zone60_315444883_2097152_31_60.covered)
theorem covered : Span 18926692980 19052522100 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_315444883_2097152
