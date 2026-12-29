import Zone65_1_120_78139299_2097152_0_37
import Zone65_1_120_78139299_2097152_37_71
import Zone65_1_120_78139299_2097152_71_103
import Zone65_1_120_78139299_2097152_103_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Six.Tile65_1_120_78139299_2097152
theorem rectangle : Rect 1 120 78139299 2097152 0 120 :=
  (glue (glue Zone65_1_120_78139299_2097152_0_37.covered Zone65_1_120_78139299_2097152_37_71.covered) (glue Zone65_1_120_78139299_2097152_71_103.covered Zone65_1_120_78139299_2097152_103_120.covered))
theorem covered : Span 1 9376715880 9628374120 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Six.Tile65_1_120_78139299_2097152
