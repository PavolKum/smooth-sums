import Zone60_208490131_2097152_0_9
import Zone60_208490131_2097152_9_16
import Zone60_208490131_2097152_16_26
import Zone60_208490131_2097152_26_34
import Zone60_208490131_2097152_34_42
import Zone60_208490131_2097152_42_51
import Zone60_208490131_2097152_51_56
import Zone60_208490131_2097152_56_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_208490131_2097152
theorem rectangle : Rect 60 208490131 2097152 0 60 := (glue (glue (glue Zone60_208490131_2097152_0_9.covered Zone60_208490131_2097152_9_16.covered) (glue Zone60_208490131_2097152_16_26.covered Zone60_208490131_2097152_26_34.covered)) (glue (glue Zone60_208490131_2097152_34_42.covered Zone60_208490131_2097152_42_51.covered) (glue Zone60_208490131_2097152_51_56.covered Zone60_208490131_2097152_56_60.covered)))
theorem covered : Span 12509407860 12635236980 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_208490131_2097152
