import Zone240_390942355_2097152_0_67
import Zone240_390942355_2097152_67_127
import Zone240_390942355_2097152_127_191
import Zone240_390942355_2097152_191_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_390942355_2097152
theorem rectangle : Rect 240 390942355 2097152 0 240 := (glue (glue Zone240_390942355_2097152_0_67.covered Zone240_390942355_2097152_67_127.covered) (glue Zone240_390942355_2097152_127_191.covered Zone240_390942355_2097152_191_240.covered))
theorem covered : Span 93826165200 94329481680 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_390942355_2097152
