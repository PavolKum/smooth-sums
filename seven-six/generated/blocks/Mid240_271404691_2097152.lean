import Zone240_271404691_2097152_0_91
import Zone240_271404691_2097152_91_181
import Zone240_271404691_2097152_181_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_271404691_2097152
theorem rectangle : Rect 240 271404691 2097152 0 240 := (glue (glue Zone240_271404691_2097152_0_91.covered Zone240_271404691_2097152_91_181.covered) Zone240_271404691_2097152_181_240.covered)
theorem covered : Span 65137125840 65640442320 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_271404691_2097152
