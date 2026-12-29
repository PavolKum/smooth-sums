import Zone65_1_60_92819363_2097152_0_41
import Zone65_1_60_92819363_2097152_41_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Six.Tile65_1_60_92819363_2097152
theorem rectangle : Rect 1 60 92819363 2097152 0 60 :=
  (glue Zone65_1_60_92819363_2097152_0_41.covered Zone65_1_60_92819363_2097152_41_60.covered)
theorem covered : Span 1 5569161780 5694990900 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Six.Tile65_1_60_92819363_2097152
