import Zone60_202198675_2097152_0_28
import Zone60_202198675_2097152_28_56
import Zone60_202198675_2097152_56_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_202198675_2097152
theorem rectangle : Rect 60 202198675 2097152 0 60 := (glue (glue Zone60_202198675_2097152_0_28.covered Zone60_202198675_2097152_28_56.covered) Zone60_202198675_2097152_56_60.covered)
theorem covered : Span 12131920500 12257749620 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_202198675_2097152
