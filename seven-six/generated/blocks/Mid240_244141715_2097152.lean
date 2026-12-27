import Zone240_244141715_2097152_0_37
import Zone240_244141715_2097152_37_73
import Zone240_244141715_2097152_73_109
import Zone240_244141715_2097152_109_145
import Zone240_244141715_2097152_145_181
import Zone240_244141715_2097152_181_217
import Zone240_244141715_2097152_217_240
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid240_244141715_2097152
theorem rectangle : Rect 240 244141715 2097152 0 240 := (glue (glue (glue Zone240_244141715_2097152_0_37.covered Zone240_244141715_2097152_37_73.covered) (glue Zone240_244141715_2097152_73_109.covered Zone240_244141715_2097152_109_145.covered)) (glue (glue Zone240_244141715_2097152_145_181.covered Zone240_244141715_2097152_181_217.covered) Zone240_244141715_2097152_217_240.covered))
theorem covered : Span 58594011600 59097328080 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid240_244141715_2097152
