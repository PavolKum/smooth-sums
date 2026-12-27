import Zone240_225267347_2097152_0_107
import Zone240_225267347_2097152_107_211
import Zone240_225267347_2097152_211_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_225267347_2097152
theorem rectangle : Rect 240 225267347 2097152 0 240 := (glue (glue Zone240_225267347_2097152_0_107.covered Zone240_225267347_2097152_107_211.covered) Zone240_225267347_2097152_211_240.covered)
theorem covered : Span 54064163280 54567479760 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_225267347_2097152
