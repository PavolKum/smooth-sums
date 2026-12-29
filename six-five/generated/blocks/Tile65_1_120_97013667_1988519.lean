import Zone65_1_120_97013667_1988519_0_67
import Zone65_1_120_97013667_1988519_67_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Six.Tile65_1_120_97013667_1988519
theorem rectangle : Rect 1 120 97013667 1988519 0 120 :=
  (glue Zone65_1_120_97013667_1988519_0_67.covered Zone65_1_120_97013667_1988519_67_120.covered)
theorem covered : Span 1 11641640040 11880262320 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Six.Tile65_1_120_97013667_1988519
