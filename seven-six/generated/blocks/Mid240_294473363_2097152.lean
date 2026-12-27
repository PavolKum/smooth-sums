import Zone240_294473363_2097152_0_47
import Zone240_294473363_2097152_47_91
import Zone240_294473363_2097152_91_137
import Zone240_294473363_2097152_137_181
import Zone240_294473363_2097152_181_227
import Zone240_294473363_2097152_227_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_294473363_2097152
theorem rectangle : Rect 240 294473363 2097152 0 240 := (glue (glue (glue Zone240_294473363_2097152_0_47.covered Zone240_294473363_2097152_47_91.covered) (glue Zone240_294473363_2097152_91_137.covered Zone240_294473363_2097152_137_181.covered)) (glue Zone240_294473363_2097152_181_227.covered Zone240_294473363_2097152_227_240.covered))
theorem covered : Span 70673607120 71176923600 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_294473363_2097152
