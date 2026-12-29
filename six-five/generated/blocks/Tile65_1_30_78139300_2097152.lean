import Zone65_1_30_78139300_2097152_0_29
import Zone65_1_30_78139300_2097152_29_30
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Six.Tile65_1_30_78139300_2097152
theorem rectangle : Rect 1 30 78139300 2097152 0 30 :=
  (glue Zone65_1_30_78139300_2097152_0_29.covered Zone65_1_30_78139300_2097152_29_30.covered)
theorem covered : Span 1 2344179000 2407093560 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Six.Tile65_1_30_78139300_2097152
