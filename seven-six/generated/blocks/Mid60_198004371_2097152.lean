import Zone60_198004371_2097152_0_6
import Zone60_198004371_2097152_6_12
import Zone60_198004371_2097152_12_18
import Zone60_198004371_2097152_18_24
import Zone60_198004371_2097152_24_30
import Zone60_198004371_2097152_30_36
import Zone60_198004371_2097152_36_42
import Zone60_198004371_2097152_42_48
import Zone60_198004371_2097152_48_54
import Zone60_198004371_2097152_54_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_198004371_2097152
theorem rectangle : Rect 60 198004371 2097152 0 60 := (glue (glue (glue (glue Zone60_198004371_2097152_0_6.covered Zone60_198004371_2097152_6_12.covered) (glue Zone60_198004371_2097152_12_18.covered Zone60_198004371_2097152_18_24.covered)) (glue (glue Zone60_198004371_2097152_24_30.covered Zone60_198004371_2097152_30_36.covered) (glue Zone60_198004371_2097152_36_42.covered Zone60_198004371_2097152_42_48.covered))) (glue Zone60_198004371_2097152_48_54.covered Zone60_198004371_2097152_54_60.covered))
theorem covered : Span 11880262260 12006091380 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_198004371_2097152
