import Zone60_390942355_2097152_0_22
import Zone60_390942355_2097152_22_42
import Zone60_390942355_2097152_42_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_390942355_2097152
theorem rectangle : Rect 60 390942355 2097152 0 60 := (glue (glue Zone60_390942355_2097152_0_22.covered Zone60_390942355_2097152_22_42.covered) Zone60_390942355_2097152_42_60.covered)
theorem covered : Span 23456541300 23582370420 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_390942355_2097152
