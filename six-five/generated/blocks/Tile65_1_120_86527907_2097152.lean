import Zone65_1_120_86527907_2097152_0_79
import Zone65_1_120_86527907_2097152_79_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Six.Tile65_1_120_86527907_2097152
theorem rectangle : Rect 1 120 86527907 2097152 0 120 :=
  (glue Zone65_1_120_86527907_2097152_0_79.covered Zone65_1_120_86527907_2097152_79_120.covered)
theorem covered : Span 1 10383348840 10635007080 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Six.Tile65_1_120_86527907_2097152
