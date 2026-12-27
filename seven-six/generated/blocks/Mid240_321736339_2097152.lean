import Zone240_321736339_2097152_0_119
import Zone240_321736339_2097152_119_233
import Zone240_321736339_2097152_233_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_321736339_2097152
theorem rectangle : Rect 240 321736339 2097152 0 240 := (glue (glue Zone240_321736339_2097152_0_119.covered Zone240_321736339_2097152_119_233.covered) Zone240_321736339_2097152_233_240.covered)
theorem covered : Span 77216721360 77720037840 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_321736339_2097152
