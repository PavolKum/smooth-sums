import Zone65_1_120_90722211_2097152_0_77
import Zone65_1_120_90722211_2097152_77_120
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Six.Tile65_1_120_90722211_2097152
theorem rectangle : Rect 1 120 90722211 2097152 0 120 :=
  (glue Zone65_1_120_90722211_2097152_0_77.covered Zone65_1_120_90722211_2097152_77_120.covered)
theorem covered : Span 1 10886665320 11138323560 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Six.Tile65_1_120_90722211_2097152
