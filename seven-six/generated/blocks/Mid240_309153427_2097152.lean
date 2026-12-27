import Zone240_309153427_2097152_0_59
import Zone240_309153427_2097152_59_113
import Zone240_309153427_2097152_113_169
import Zone240_309153427_2097152_169_229
import Zone240_309153427_2097152_229_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_309153427_2097152
theorem rectangle : Rect 240 309153427 2097152 0 240 := (glue (glue (glue Zone240_309153427_2097152_0_59.covered Zone240_309153427_2097152_59_113.covered) (glue Zone240_309153427_2097152_113_169.covered Zone240_309153427_2097152_169_229.covered)) Zone240_309153427_2097152_229_240.covered)
theorem covered : Span 74196822480 74700138960 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_309153427_2097152
