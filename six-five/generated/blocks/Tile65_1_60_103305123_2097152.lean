import Zone65_1_60_103305123_2097152_0_43
import Zone65_1_60_103305123_2097152_43_60
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Six.Tile65_1_60_103305123_2097152
theorem rectangle : Rect 1 60 103305123 2097152 0 60 :=
  (glue Zone65_1_60_103305123_2097152_0_43.covered Zone65_1_60_103305123_2097152_43_60.covered)
theorem covered : Span 1 6198307380 6324136500 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Six.Tile65_1_60_103305123_2097152
