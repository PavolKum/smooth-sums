import Zone240_292376211_2097152_0_41
import Zone240_292376211_2097152_41_77
import Zone240_292376211_2097152_77_113
import Zone240_292376211_2097152_113_151
import Zone240_292376211_2097152_151_191
import Zone240_292376211_2097152_191_227
import Zone240_292376211_2097152_227_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_292376211_2097152
theorem rectangle : Rect 240 292376211 2097152 0 240 := (glue (glue (glue Zone240_292376211_2097152_0_41.covered Zone240_292376211_2097152_41_77.covered) (glue Zone240_292376211_2097152_77_113.covered Zone240_292376211_2097152_113_151.covered)) (glue (glue Zone240_292376211_2097152_151_191.covered Zone240_292376211_2097152_191_227.covered) Zone240_292376211_2097152_227_240.covered))
theorem covered : Span 70170290640 70673607120 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_292376211_2097152
