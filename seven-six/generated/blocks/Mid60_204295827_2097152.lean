import Zone60_204295827_2097152_0_11
import Zone60_204295827_2097152_11_21
import Zone60_204295827_2097152_21_32
import Zone60_204295827_2097152_32_42
import Zone60_204295827_2097152_42_52
import Zone60_204295827_2097152_52_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_204295827_2097152
theorem rectangle : Rect 60 204295827 2097152 0 60 := (glue (glue (glue Zone60_204295827_2097152_0_11.covered Zone60_204295827_2097152_11_21.covered) (glue Zone60_204295827_2097152_21_32.covered Zone60_204295827_2097152_32_42.covered)) (glue Zone60_204295827_2097152_42_52.covered Zone60_204295827_2097152_52_60.covered))
theorem covered : Span 12257749620 12383578740 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_204295827_2097152
