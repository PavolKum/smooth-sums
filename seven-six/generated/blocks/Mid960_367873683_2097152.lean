import Zone960_367873683_2097152_0_180
import Zone960_367873683_2097152_180_360
import Zone960_367873683_2097152_360_539
import Zone960_367873683_2097152_539_719
import Zone960_367873683_2097152_719_899
import Zone960_367873683_2097152_899_960
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid960_367873683_2097152
theorem rectangle : Rect 960 367873683 2097152 0 960 := (glue (glue (glue Zone960_367873683_2097152_0_180.covered Zone960_367873683_2097152_180_360.covered) (glue Zone960_367873683_2097152_360_539.covered Zone960_367873683_2097152_539_719.covered)) (glue Zone960_367873683_2097152_719_899.covered Zone960_367873683_2097152_899_960.covered))
theorem covered : Span 353158735680 355172001600 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid960_367873683_2097152
