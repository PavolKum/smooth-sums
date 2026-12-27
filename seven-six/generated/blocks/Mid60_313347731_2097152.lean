import Zone60_313347731_2097152_0_21
import Zone60_313347731_2097152_21_42
import Zone60_313347731_2097152_42_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_313347731_2097152
theorem rectangle : Rect 60 313347731 2097152 0 60 := (glue (glue Zone60_313347731_2097152_0_21.covered Zone60_313347731_2097152_21_42.covered) Zone60_313347731_2097152_42_60.covered)
theorem covered : Span 18800863860 18926692980 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_313347731_2097152
