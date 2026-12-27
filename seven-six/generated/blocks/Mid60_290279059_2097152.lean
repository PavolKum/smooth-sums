import Zone60_290279059_2097152_0_11
import Zone60_290279059_2097152_11_22
import Zone60_290279059_2097152_22_33
import Zone60_290279059_2097152_33_44
import Zone60_290279059_2097152_44_55
import Zone60_290279059_2097152_55_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_290279059_2097152
theorem rectangle : Rect 60 290279059 2097152 0 60 := (glue (glue (glue Zone60_290279059_2097152_0_11.covered Zone60_290279059_2097152_11_22.covered) (glue Zone60_290279059_2097152_22_33.covered Zone60_290279059_2097152_33_44.covered)) (glue Zone60_290279059_2097152_44_55.covered Zone60_290279059_2097152_55_60.covered))
theorem covered : Span 17416743540 17542572660 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_290279059_2097152
