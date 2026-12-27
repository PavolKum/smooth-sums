import Zone240_246238867_2097152_0_67
import Zone240_246238867_2097152_67_133
import Zone240_246238867_2097152_133_203
import Zone240_246238867_2097152_203_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_246238867_2097152
theorem rectangle : Rect 240 246238867 2097152 0 240 := (glue (glue Zone240_246238867_2097152_0_67.covered Zone240_246238867_2097152_67_133.covered) (glue Zone240_246238867_2097152_133_203.covered Zone240_246238867_2097152_203_240.covered))
theorem covered : Span 59097328080 59600644560 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_246238867_2097152
