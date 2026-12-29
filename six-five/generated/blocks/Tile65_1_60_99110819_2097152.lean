import Zone65_1_60_99110819_2097152_0_31
import Zone65_1_60_99110819_2097152_31_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Six.Tile65_1_60_99110819_2097152
theorem rectangle : Rect 1 60 99110819 2097152 0 60 :=
  (glue Zone65_1_60_99110819_2097152_0_31.covered Zone65_1_60_99110819_2097152_31_60.covered)
theorem covered : Span 1 5946649140 6072478260 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Six.Tile65_1_60_99110819_2097152
