import Zone240_242044563_2097152_0_61
import Zone240_242044563_2097152_61_121
import Zone240_242044563_2097152_121_181
import Zone240_242044563_2097152_181_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_242044563_2097152
theorem rectangle : Rect 240 242044563 2097152 0 240 := (glue (glue Zone240_242044563_2097152_0_61.covered Zone240_242044563_2097152_61_121.covered) (glue Zone240_242044563_2097152_121_181.covered Zone240_242044563_2097152_181_240.covered))
theorem covered : Span 58090695120 58594011600 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_242044563_2097152
