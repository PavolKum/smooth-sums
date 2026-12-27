import Zone480_198004371_2097152_0_133
import Zone480_198004371_2097152_133_263
import Zone480_198004371_2097152_263_397
import Zone480_198004371_2097152_397_480
set_option autoImplicit false
set_option maxHeartbeats 6000000
namespace Oct.Bridge.Mid480_198004371_2097152
theorem rectangle : Rect 480 198004371 2097152 0 480 := (glue (glue Zone480_198004371_2097152_0_133.covered Zone480_198004371_2097152_133_263.covered) (glue Zone480_198004371_2097152_263_397.covered Zone480_198004371_2097152_397_480.covered))
theorem covered : Span 95042098080 96048731040 :=
  consecutive (by decide) rectangle
#check covered
#print axioms covered
end Oct.Bridge.Mid480_198004371_2097152
