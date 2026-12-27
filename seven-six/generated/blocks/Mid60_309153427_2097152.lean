import Zone60_309153427_2097152_0_16
import Zone60_309153427_2097152_16_31
import Zone60_309153427_2097152_31_46
import Zone60_309153427_2097152_46_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_309153427_2097152
theorem rectangle : Rect 60 309153427 2097152 0 60 := (glue (glue Zone60_309153427_2097152_0_16.covered Zone60_309153427_2097152_16_31.covered) (glue Zone60_309153427_2097152_31_46.covered Zone60_309153427_2097152_46_60.covered))
theorem covered : Span 18549205620 18675034740 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_309153427_2097152
