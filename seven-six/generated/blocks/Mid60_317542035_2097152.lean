import Zone60_317542035_2097152_0_36
import Zone60_317542035_2097152_36_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_317542035_2097152
theorem rectangle : Rect 60 317542035 2097152 0 60 := (glue Zone60_317542035_2097152_0_36.covered Zone60_317542035_2097152_36_60.covered)
theorem covered : Span 19052522100 19178351220 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_317542035_2097152
