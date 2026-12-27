import Zone60_286084755_2097152_0_23
import Zone60_286084755_2097152_23_46
import Zone60_286084755_2097152_46_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_286084755_2097152
theorem rectangle : Rect 60 286084755 2097152 0 60 := (glue (glue Zone60_286084755_2097152_0_23.covered Zone60_286084755_2097152_23_46.covered) Zone60_286084755_2097152_46_60.covered)
theorem covered : Span 17165085300 17290914420 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_286084755_2097152
