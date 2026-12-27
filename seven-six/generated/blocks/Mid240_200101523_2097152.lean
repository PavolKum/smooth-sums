import Zone240_200101523_2097152_0_91
import Zone240_200101523_2097152_91_181
import Zone240_200101523_2097152_181_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_200101523_2097152
theorem rectangle : Rect 240 200101523 2097152 0 240 := (glue (glue Zone240_200101523_2097152_0_91.covered Zone240_200101523_2097152_91_181.covered) Zone240_200101523_2097152_181_240.covered)
theorem covered : Span 48024365520 48527682000 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_200101523_2097152
