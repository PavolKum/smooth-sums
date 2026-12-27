import Zone60_248336019_2097152_0_13
import Zone60_248336019_2097152_13_25
import Zone60_248336019_2097152_25_37
import Zone60_248336019_2097152_37_49
import Zone60_248336019_2097152_49_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_248336019_2097152
theorem rectangle : Rect 60 248336019 2097152 0 60 := (glue (glue (glue Zone60_248336019_2097152_0_13.covered Zone60_248336019_2097152_13_25.covered) (glue Zone60_248336019_2097152_25_37.covered Zone60_248336019_2097152_37_49.covered)) Zone60_248336019_2097152_49_60.covered)
theorem covered : Span 14900161140 15025990260 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_248336019_2097152
