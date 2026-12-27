import Zone60_250433171_2097152_0_15
import Zone60_250433171_2097152_15_29
import Zone60_250433171_2097152_29_44
import Zone60_250433171_2097152_44_59
import Zone60_250433171_2097152_59_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_250433171_2097152
theorem rectangle : Rect 60 250433171 2097152 0 60 := (glue (glue (glue Zone60_250433171_2097152_0_15.covered Zone60_250433171_2097152_15_29.covered) (glue Zone60_250433171_2097152_29_44.covered Zone60_250433171_2097152_44_59.covered)) Zone60_250433171_2097152_59_60.covered)
theorem covered : Span 15025990260 15151819380 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_250433171_2097152
