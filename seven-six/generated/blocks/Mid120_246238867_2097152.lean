import Zone120_246238867_2097152_0_29
import Zone120_246238867_2097152_29_57
import Zone120_246238867_2097152_57_85
import Zone120_246238867_2097152_85_113
import Zone120_246238867_2097152_113_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_246238867_2097152
theorem rectangle : Rect 120 246238867 2097152 0 120 := (glue (glue (glue Zone120_246238867_2097152_0_29.covered Zone120_246238867_2097152_29_57.covered) (glue Zone120_246238867_2097152_57_85.covered Zone120_246238867_2097152_85_113.covered)) Zone120_246238867_2097152_113_120.covered)
theorem covered : Span 29548664040 29800322280 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_246238867_2097152
