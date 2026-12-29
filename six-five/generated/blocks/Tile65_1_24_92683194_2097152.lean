import Zone65_1_24_92683194_2097152_0_23
import Zone65_1_24_92683194_2097152_23_24
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Six.Tile65_1_24_92683194_2097152
theorem rectangle : Rect 1 24 92683194 2097152 0 24 :=
  (glue Zone65_1_24_92683194_2097152_0_23.covered Zone65_1_24_92683194_2097152_23_24.covered)
theorem covered : Span 1 2224396656 2274728304 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Six.Tile65_1_24_92683194_2097152
