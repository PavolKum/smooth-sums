import Zone240_239947411_2097152_0_61
import Zone240_239947411_2097152_61_121
import Zone240_239947411_2097152_121_181
import Zone240_239947411_2097152_181_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_239947411_2097152
theorem rectangle : Rect 240 239947411 2097152 0 240 := (glue (glue Zone240_239947411_2097152_0_61.covered Zone240_239947411_2097152_61_121.covered) (glue Zone240_239947411_2097152_121_181.covered Zone240_239947411_2097152_181_240.covered))
theorem covered : Span 57587378640 58090695120 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_239947411_2097152
