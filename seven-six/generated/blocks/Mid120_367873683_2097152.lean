import Zone120_367873683_2097152_0_113
import Zone120_367873683_2097152_113_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid120_367873683_2097152
theorem rectangle : Rect 120 367873683 2097152 0 120 := (glue Zone120_367873683_2097152_0_113.covered Zone120_367873683_2097152_113_120.covered)
theorem covered : Span 44144841960 44396500200 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid120_367873683_2097152
