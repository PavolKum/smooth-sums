import Zone60_298667667_2097152_0_29
import Zone60_298667667_2097152_29_58
import Zone60_298667667_2097152_58_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_298667667_2097152
theorem rectangle : Rect 60 298667667 2097152 0 60 := (glue (glue Zone60_298667667_2097152_0_29.covered Zone60_298667667_2097152_29_58.covered) Zone60_298667667_2097152_58_60.covered)
theorem covered : Span 17920060020 18045889140 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_298667667_2097152
