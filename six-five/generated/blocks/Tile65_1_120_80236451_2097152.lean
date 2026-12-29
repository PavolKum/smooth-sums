import Zone65_1_120_80236451_2097152_0_53
import Zone65_1_120_80236451_2097152_53_107
import Zone65_1_120_80236451_2097152_107_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Six.Tile65_1_120_80236451_2097152
theorem rectangle : Rect 1 120 80236451 2097152 0 120 :=
  (glue (glue Zone65_1_120_80236451_2097152_0_53.covered Zone65_1_120_80236451_2097152_53_107.covered) Zone65_1_120_80236451_2097152_107_120.covered)
theorem covered : Span 1 9628374120 9880032360 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Six.Tile65_1_120_80236451_2097152
