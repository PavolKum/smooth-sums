import Zone65_1_120_76042147_2097152_0_47
import Zone65_1_120_76042147_2097152_47_97
import Zone65_1_120_76042147_2097152_97_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Six.Tile65_1_120_76042147_2097152
theorem rectangle : Rect 1 120 76042147 2097152 0 120 :=
  (glue (glue Zone65_1_120_76042147_2097152_0_47.covered Zone65_1_120_76042147_2097152_47_97.covered) Zone65_1_120_76042147_2097152_97_120.covered)
theorem covered : Span 1 9125057640 9376715880 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Six.Tile65_1_120_76042147_2097152
