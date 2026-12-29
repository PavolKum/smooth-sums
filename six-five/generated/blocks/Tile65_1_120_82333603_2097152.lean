import Zone65_1_120_82333603_2097152_0_23
import Zone65_1_120_82333603_2097152_23_47
import Zone65_1_120_82333603_2097152_47_71
import Zone65_1_120_82333603_2097152_71_91
import Zone65_1_120_82333603_2097152_91_113
import Zone65_1_120_82333603_2097152_113_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Six.Tile65_1_120_82333603_2097152
theorem rectangle : Rect 1 120 82333603 2097152 0 120 :=
  (glue (glue (glue Zone65_1_120_82333603_2097152_0_23.covered Zone65_1_120_82333603_2097152_23_47.covered) (glue Zone65_1_120_82333603_2097152_47_71.covered Zone65_1_120_82333603_2097152_71_91.covered)) (glue Zone65_1_120_82333603_2097152_91_113.covered Zone65_1_120_82333603_2097152_113_120.covered))
theorem covered : Span 1 9880032360 10131690600 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Six.Tile65_1_120_82333603_2097152
