import Zone480_367873683_2097152_0_179
import Zone480_367873683_2097152_179_359
import Zone480_367873683_2097152_359_480
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid480_367873683_2097152
theorem rectangle : Rect 480 367873683 2097152 0 480 := (glue (glue Zone480_367873683_2097152_0_179.covered Zone480_367873683_2097152_179_359.covered) Zone480_367873683_2097152_359_480.covered)
theorem covered : Span 176579367840 177586000800 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid480_367873683_2097152
