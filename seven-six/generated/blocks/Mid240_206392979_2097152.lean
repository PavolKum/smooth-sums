import Zone240_206392979_2097152_0_41
import Zone240_206392979_2097152_41_79
import Zone240_206392979_2097152_79_119
import Zone240_206392979_2097152_119_157
import Zone240_206392979_2097152_157_197
import Zone240_206392979_2097152_197_235
import Zone240_206392979_2097152_235_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_206392979_2097152
theorem rectangle : Rect 240 206392979 2097152 0 240 := (glue (glue (glue Zone240_206392979_2097152_0_41.covered Zone240_206392979_2097152_41_79.covered) (glue Zone240_206392979_2097152_79_119.covered Zone240_206392979_2097152_119_157.covered)) (glue (glue Zone240_206392979_2097152_157_197.covered Zone240_206392979_2097152_197_235.covered) Zone240_206392979_2097152_235_240.covered))
theorem covered : Span 49534314960 50037631440 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_206392979_2097152
