import Zone60_323833491_2097152_0_53
import Zone60_323833491_2097152_53_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_323833491_2097152
theorem rectangle : Rect 60 323833491 2097152 0 60 := (glue Zone60_323833491_2097152_0_53.covered Zone60_323833491_2097152_53_60.covered)
theorem covered : Span 19430009460 19555838580 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_323833491_2097152
