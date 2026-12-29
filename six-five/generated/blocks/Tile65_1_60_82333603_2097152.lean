import Zone65_1_60_82333603_2097152_0_47
import Zone65_1_60_82333603_2097152_47_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Six.Tile65_1_60_82333603_2097152
theorem rectangle : Rect 1 60 82333603 2097152 0 60 :=
  (glue Zone65_1_60_82333603_2097152_0_47.covered Zone65_1_60_82333603_2097152_47_60.covered)
theorem covered : Span 1 4940016180 5065845300 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Six.Tile65_1_60_82333603_2097152
