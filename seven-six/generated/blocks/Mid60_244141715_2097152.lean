import Zone60_244141715_2097152_0_14
import Zone60_244141715_2097152_14_28
import Zone60_244141715_2097152_28_42
import Zone60_244141715_2097152_42_56
import Zone60_244141715_2097152_56_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_244141715_2097152
theorem rectangle : Rect 60 244141715 2097152 0 60 := (glue (glue (glue Zone60_244141715_2097152_0_14.covered Zone60_244141715_2097152_14_28.covered) (glue Zone60_244141715_2097152_28_42.covered Zone60_244141715_2097152_42_56.covered)) Zone60_244141715_2097152_56_60.covered)
theorem covered : Span 14648502900 14774332020 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_244141715_2097152
