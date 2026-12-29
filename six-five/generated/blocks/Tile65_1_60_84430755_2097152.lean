import Zone65_1_60_84430755_2097152_0_23
import Zone65_1_60_84430755_2097152_23_49
import Zone65_1_60_84430755_2097152_49_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Six.Tile65_1_60_84430755_2097152
theorem rectangle : Rect 1 60 84430755 2097152 0 60 :=
  (glue (glue Zone65_1_60_84430755_2097152_0_23.covered Zone65_1_60_84430755_2097152_23_49.covered) Zone65_1_60_84430755_2097152_49_60.covered)
theorem covered : Span 1 5065845300 5191674420 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Six.Tile65_1_60_84430755_2097152
