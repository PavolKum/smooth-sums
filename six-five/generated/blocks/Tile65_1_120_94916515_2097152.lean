import Zone65_1_120_94916515_2097152_0_29
import Zone65_1_120_94916515_2097152_29_53
import Zone65_1_120_94916515_2097152_53_79
import Zone65_1_120_94916515_2097152_79_107
import Zone65_1_120_94916515_2097152_107_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Six.Tile65_1_120_94916515_2097152
theorem rectangle : Rect 1 120 94916515 2097152 0 120 :=
  (glue (glue (glue Zone65_1_120_94916515_2097152_0_29.covered Zone65_1_120_94916515_2097152_29_53.covered) (glue Zone65_1_120_94916515_2097152_53_79.covered Zone65_1_120_94916515_2097152_79_107.covered)) Zone65_1_120_94916515_2097152_107_120.covered)
theorem covered : Span 1 11389981800 11641640040 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Six.Tile65_1_120_94916515_2097152
