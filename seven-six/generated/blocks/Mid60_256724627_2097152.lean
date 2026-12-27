import Zone60_256724627_2097152_0_16
import Zone60_256724627_2097152_16_32
import Zone60_256724627_2097152_32_48
import Zone60_256724627_2097152_48_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_256724627_2097152
theorem rectangle : Rect 60 256724627 2097152 0 60 := (glue (glue Zone60_256724627_2097152_0_16.covered Zone60_256724627_2097152_16_32.covered) (glue Zone60_256724627_2097152_32_48.covered Zone60_256724627_2097152_48_60.covered))
theorem covered : Span 15403477620 15529306740 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_256724627_2097152
