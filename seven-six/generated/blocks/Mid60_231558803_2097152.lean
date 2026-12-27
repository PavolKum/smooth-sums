import Zone60_231558803_2097152_0_12
import Zone60_231558803_2097152_12_24
import Zone60_231558803_2097152_24_36
import Zone60_231558803_2097152_36_48
import Zone60_231558803_2097152_48_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_231558803_2097152
theorem rectangle : Rect 60 231558803 2097152 0 60 := (glue (glue (glue Zone60_231558803_2097152_0_12.covered Zone60_231558803_2097152_12_24.covered) (glue Zone60_231558803_2097152_24_36.covered Zone60_231558803_2097152_36_48.covered)) Zone60_231558803_2097152_48_60.covered)
theorem covered : Span 13893528180 14019357300 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_231558803_2097152
