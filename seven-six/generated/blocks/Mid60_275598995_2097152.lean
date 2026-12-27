import Zone60_275598995_2097152_0_17
import Zone60_275598995_2097152_17_34
import Zone60_275598995_2097152_34_51
import Zone60_275598995_2097152_51_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_275598995_2097152
theorem rectangle : Rect 60 275598995 2097152 0 60 := (glue (glue Zone60_275598995_2097152_0_17.covered Zone60_275598995_2097152_17_34.covered) (glue Zone60_275598995_2097152_34_51.covered Zone60_275598995_2097152_51_60.covered))
theorem covered : Span 16535939700 16661768820 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_275598995_2097152
