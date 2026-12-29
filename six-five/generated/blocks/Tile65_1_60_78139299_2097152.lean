import Zone65_1_60_78139299_2097152_0_23
import Zone65_1_60_78139299_2097152_23_47
import Zone65_1_60_78139299_2097152_47_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Six.Tile65_1_60_78139299_2097152
theorem rectangle : Rect 1 60 78139299 2097152 0 60 :=
  (glue (glue Zone65_1_60_78139299_2097152_0_23.covered Zone65_1_60_78139299_2097152_23_47.covered) Zone65_1_60_78139299_2097152_47_60.covered)
theorem covered : Span 1 4688357940 4814187060 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Six.Tile65_1_60_78139299_2097152
