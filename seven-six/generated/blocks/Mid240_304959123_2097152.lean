import Zone240_304959123_2097152_0_67
import Zone240_304959123_2097152_67_131
import Zone240_304959123_2097152_131_193
import Zone240_304959123_2097152_193_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_304959123_2097152
theorem rectangle : Rect 240 304959123 2097152 0 240 := (glue (glue Zone240_304959123_2097152_0_67.covered Zone240_304959123_2097152_67_131.covered) (glue Zone240_304959123_2097152_131_193.covered Zone240_304959123_2097152_193_240.covered))
theorem covered : Span 73190189520 73693506000 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_304959123_2097152
