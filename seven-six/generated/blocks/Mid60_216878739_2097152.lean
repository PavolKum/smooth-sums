import Zone60_216878739_2097152_0_17
import Zone60_216878739_2097152_17_35
import Zone60_216878739_2097152_35_52
import Zone60_216878739_2097152_52_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_216878739_2097152
theorem rectangle : Rect 60 216878739 2097152 0 60 := (glue (glue Zone60_216878739_2097152_0_17.covered Zone60_216878739_2097152_17_35.covered) (glue Zone60_216878739_2097152_35_52.covered Zone60_216878739_2097152_52_60.covered))
theorem covered : Span 13012724340 13138553460 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_216878739_2097152
