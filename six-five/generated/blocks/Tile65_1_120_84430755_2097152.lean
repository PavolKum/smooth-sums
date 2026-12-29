import Zone65_1_120_84430755_2097152_0_43
import Zone65_1_120_84430755_2097152_43_79
import Zone65_1_120_84430755_2097152_79_119
import Zone65_1_120_84430755_2097152_119_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Six.Tile65_1_120_84430755_2097152
theorem rectangle : Rect 1 120 84430755 2097152 0 120 :=
  (glue (glue Zone65_1_120_84430755_2097152_0_43.covered Zone65_1_120_84430755_2097152_43_79.covered) (glue Zone65_1_120_84430755_2097152_79_119.covered Zone65_1_120_84430755_2097152_119_120.covered))
theorem covered : Span 1 10131690600 10383348840 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Six.Tile65_1_120_84430755_2097152
