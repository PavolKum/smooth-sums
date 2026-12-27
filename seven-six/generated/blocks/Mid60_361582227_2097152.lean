import Zone60_361582227_2097152_0_37
import Zone60_361582227_2097152_37_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid60_361582227_2097152
theorem rectangle : Rect 60 361582227 2097152 0 60 := (glue Zone60_361582227_2097152_0_37.covered Zone60_361582227_2097152_37_60.covered)
theorem covered : Span 21694933620 21820762740 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid60_361582227_2097152
