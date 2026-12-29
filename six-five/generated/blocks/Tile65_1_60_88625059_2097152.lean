import Zone65_1_60_88625059_2097152_0_19
import Zone65_1_60_88625059_2097152_19_41
import Zone65_1_60_88625059_2097152_41_53
import Zone65_1_60_88625059_2097152_53_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Six.Tile65_1_60_88625059_2097152
theorem rectangle : Rect 1 60 88625059 2097152 0 60 :=
  (glue (glue Zone65_1_60_88625059_2097152_0_19.covered Zone65_1_60_88625059_2097152_19_41.covered) (glue Zone65_1_60_88625059_2097152_41_53.covered Zone65_1_60_88625059_2097152_53_60.covered))
theorem covered : Span 1 5317503540 5443332660 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Six.Tile65_1_60_88625059_2097152
