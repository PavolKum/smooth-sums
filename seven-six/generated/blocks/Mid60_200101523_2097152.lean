import Zone60_200101523_2097152_0_18
import Zone60_200101523_2097152_18_36
import Zone60_200101523_2097152_36_54
import Zone60_200101523_2097152_54_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_200101523_2097152
theorem rectangle : Rect 60 200101523 2097152 0 60 := (glue (glue Zone60_200101523_2097152_0_18.covered Zone60_200101523_2097152_18_36.covered) (glue Zone60_200101523_2097152_36_54.covered Zone60_200101523_2097152_54_60.covered))
theorem covered : Span 12006091380 12131920500 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_200101523_2097152
