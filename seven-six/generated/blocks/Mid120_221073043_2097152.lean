import Zone120_221073043_2097152_0_45
import Zone120_221073043_2097152_45_89
import Zone120_221073043_2097152_89_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_221073043_2097152
theorem rectangle : Rect 120 221073043 2097152 0 120 := (glue (glue Zone120_221073043_2097152_0_45.covered Zone120_221073043_2097152_45_89.covered) Zone120_221073043_2097152_89_120.covered)
theorem covered : Span 26528765160 26780423400 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_221073043_2097152
