import Zone65_1_120_92819363_2097152_0_31
import Zone65_1_120_92819363_2097152_31_61
import Zone65_1_120_92819363_2097152_61_91
import Zone65_1_120_92819363_2097152_91_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Six.Tile65_1_120_92819363_2097152
theorem rectangle : Rect 1 120 92819363 2097152 0 120 :=
  (glue (glue Zone65_1_120_92819363_2097152_0_31.covered Zone65_1_120_92819363_2097152_31_61.covered) (glue Zone65_1_120_92819363_2097152_61_91.covered Zone65_1_120_92819363_2097152_91_120.covered))
theorem covered : Span 1 11138323560 11389981800 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Six.Tile65_1_120_92819363_2097152
