import Zone65_1_60_97013667_2097152_0_49
import Zone65_1_60_97013667_2097152_49_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Six.Tile65_1_60_97013667_2097152
theorem rectangle : Rect 1 60 97013667 2097152 0 60 :=
  (glue Zone65_1_60_97013667_2097152_0_49.covered Zone65_1_60_97013667_2097152_49_60.covered)
theorem covered : Span 1 5820820020 5946649140 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Six.Tile65_1_60_97013667_2097152
